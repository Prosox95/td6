import 'package:flutter_test/flutter_test.dart';
import 'package:serie_liste/services/serie_api_service.dart';
import '../../mocks/mock_http_client.dart';
import '../../helpers/test_data.dart';

void main() {
  test('fetchSeries retourne une liste de Series en cas de succès', () async {
    final service = SerieApiService(
      client: MockHttpClient(body: mockSeriesJson),
    );
    final series = await service.fetchSeries();

    expect(series.length, 2);
    expect(series[0].nom, 'Breaking Bad');
  });

  test('fetchSeries lève une exception en cas d\'erreur 500', () {
    final service = SerieApiService(
      client: MockHttpClient(statusCode: 500, body: ''),
    );
    expect(() => service.fetchSeries(), throwsException);
  });
}
