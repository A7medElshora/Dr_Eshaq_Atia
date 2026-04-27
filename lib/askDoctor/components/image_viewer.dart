import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart' show Vector3;

import '../../app/app_constants.dart';

class ImageViewer extends StatefulWidget {
  final dynamic message;

  const ImageViewer({super.key, required this.message});

  @override
  State<ImageViewer> createState() => _ImageViewerState();
}

class _ImageViewerState extends State<ImageViewer> {
  var _scale = 1.0;
  var _previousScale = 1.0;
  var _rotate = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.8,
            child: GestureDetector(
              child: RotatedBox(
                quarterTurns: _rotate,
                child: Transform(
                  alignment: FractionalOffset.center,
                  transform: Matrix4.diagonal3(Vector3(_scale, _scale, _scale)),
                  child: Center(
                    child: Hero(
                      tag: widget.message['Id'].toString(),
                      child: Image(
                        // width: MediaQuery.of(context).size.width * 0.6,
                        fit: BoxFit.contain,
                        image: NetworkImage(
                            '${AppConstants.baseUrl}${widget.message['image_url']}'),
                      ),
                    ),
                  ),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
              onScaleStart: (ss) {
                _previousScale = _scale;
                setState(() {});
              },
              onScaleUpdate: (su) {
                _scale = _previousScale * su.scale;
                setState(() {});
              },
              onScaleEnd: (se) {
                _previousScale = 1.0;
                setState(() {});
              },
              onDoubleTap: () {
                if (_scale >= 2.0) {
                  _scale /= 3;
                } else {
                  _scale *= 2;
                }
                setState(() {});
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _rotate++;
                  });
                },
                icon: const Icon(Icons.rotate_right_outlined),
                iconSize: 30,
              ),
              Center(
                child: CircleAvatar(
                  radius: 25,
                  backgroundColor: const Color(0xffd4d1d1),
                  child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.clear),
                    color: Colors.black,
                    iconSize: 30,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _rotate--;
                  });
                },
                icon: const Icon(Icons.rotate_left_outlined),
                iconSize: 30,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
