// Chart symbols after the planet labels of the North-Indian charts and the
// legend line under the Brihad charts (Node SDK test/chart-symbols.test.ts).
library;

import 'package:lifeastroapi/src/pdf/templates/kundli_brihad.dart';
import 'package:lifeastroapi/src/pdf/templates/kundli_brihad_sections.dart';
import 'package:lifeastroapi/src/pdf/templates/north_indian_chart.dart';
import 'package:test/test.dart';

void main() {
  test('marks retrograde, combust, vargottama, exalted and debilitated', () {
    expect(chartSymbols(const ChartPlanet(label: 'Sa', house: 1)), '');
    expect(
        chartSymbols(const ChartPlanet(
            label: 'Sa',
            house: 1,
            retro: true,
            vargottama: true,
            dignity: 'debilitated')),
        '*□↓');
    expect(
        chartSymbols(const ChartPlanet(
            label: 'Me', house: 1, combust: true, dignity: 'exalted')),
        '^↑');
    expect(
        chartSymbols(
            const ChartPlanet(label: 'Ju', house: 1, dignity: 'own_sign')),
        '');
    final svg = northIndianChartSvg(lagnaSignIndex: 4, planets: const [
      ChartPlanet(
          label: 'श',
          house: 9,
          retro: true,
          vargottama: true,
          dignity: 'debilitated'),
    ]);
    expect(svg, contains('>श<tspan font-size="125%">*□↓</tspan></tspan>'));
  });

  test('legend line is escaped and empty without text', () {
    expect(chartLegend(null), '');
    expect(chartLegend(''), '');
    expect(chartLegend('* वक्री   ^ अस्त'), contains('* वक्री   ^ अस्त'));
    expect(chartLegend('<b>'), contains('&lt;b&gt;'));
  });

  test('Brihad charts carry the report flags and the legend', () {
    final html = renderKundliBrihadHtml({
      'Locale': 'hi',
      'Ascendant': {'sign': 'Aquarius'},
      'Planets': [
        {
          'name': 'Jupiter',
          'house_num': 6,
          'retro': true,
          'vargottama': true,
          'dignity': 'exalted'
        },
        {
          'name': 'Mercury',
          'house_num': 10,
          'combust': true,
          'dignity': 'debilitated'
        },
        {'name': 'Sun', 'house_num': 10},
      ],
      'DivisionalCharts': [
        {
          'varga': 'D9',
          'name': 'Navamsa',
          'lagna_sign': 'Leo',
          'planets': [
            {
              'name': 'Jupiter',
              'sign': 'Cancer',
              'house': 12,
              'retro': true,
              'vargottama': true,
              'dignity': 'exalted'
            },
          ],
        },
      ],
    });
    expect(html, contains('>गु<tspan font-size="125%">*□↑</tspan></tspan>'));
    expect(html, contains('>बु<tspan font-size="125%">^↓</tspan></tspan>'));
    expect(html, contains('>सू</tspan>'));
    expect(
        html,
        contains(
            '<div class="chart-legend" style="text-align:center;font-size:8.5pt;color:#5a5a5a;margin:1mm 0 2mm;">* वक्री   ^ अस्त   □ वर्गोत्तम   ↑ उच्च   ↓ नीच</div>'));
    // The charts row and the D9 block.
    expect('class="chart-legend"'.allMatches(html), hasLength(2));
  });
}
