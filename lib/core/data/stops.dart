import '../models/explorer_stop.dart';
import 'stops_dunya.dart';
import 'stops_turkiye.dart';

/// Bütün duraklar, seyahat sırasıyla: önce Türkiye, sonra dünya.
const List<ExplorerStop> allStops = [...turkiyeStops, ...dunyaStops];
