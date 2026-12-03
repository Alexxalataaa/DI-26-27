import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';
import 'package:wikipedia/src/model/article.dart';
import 'package:wikipedia/src/model/search_results.dart';
import 'package:wikipedia/src/model/summary.dart';

const dartLangSummaryJson = 'test/test_data/dart_lang_summary.json';
const catExtractJson = 'test/test_data/cat_extract.json';
const openSearchResponse = 'test/test_data/open_search_response.json';
