import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final String text;
  final VoidCallback ontap;
  final bool isLoading;

  const Button({
    super.key,
    required this.text,
    required this.ontap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : ontap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: double.infinity,
          height: 50,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isLoading ? Color(0xFF007BFF).withOpacity(0.7) : Color(0xFF007BFF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: isLoading
                ? SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    text,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
