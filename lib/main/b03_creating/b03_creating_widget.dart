import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'b03_creating_model.dart';
export 'b03_creating_model.dart';

class B03CreatingWidget extends StatefulWidget {
  const B03CreatingWidget({
    super.key,
    required this.textAffirmation,
    required this.voice,
    required this.nameAffirmation,
  });

  final String? textAffirmation;
  final String? voice;
  final String? nameAffirmation;

  static String routeName = 'B03-Creating';
  static String routePath = '/b03Creating';

  @override
  State<B03CreatingWidget> createState() => _B03CreatingWidgetState();
}

class _B03CreatingWidgetState extends State<B03CreatingWidget> {
  late B03CreatingModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => B03CreatingModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.audioPathAffirmation = await actions.speechAI(
        widget.textAffirmation!,
        'sk-6H8toVZaAVN3wHF9tMNwfUz86K4c6hGs',
        widget.voice!,
      );

      context.pushNamed(
        B04AffirmationWidget.routeName,
        queryParameters: {
          'addAffirmation': serializeParam(
            _model.audioPathAffirmation,
            ParamType.String,
          ),
          'nameAffirmation': serializeParam(
            widget.nameAffirmation,
            ParamType.String,
          ),
        }.withoutNulls,
      );
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            image: DecorationImage(
              fit: BoxFit.cover,
              image: Image.asset(
                'assets/images/backgr.png',
              ).image,
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 264.0, 0.0, 0.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Создаем аффирмацию для вас...',
                  style: FlutterFlowTheme.of(context).titleLarge.override(
                        font: GoogleFonts.inter(
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleLarge.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).info,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).titleLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleLarge.fontStyle,
                      ),
                ),
                Lottie.asset(
                  'assets/jsons/meditation_app.json',
                  width: 150.0,
                  height: 150.0,
                  fit: BoxFit.cover,
                  animate: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
