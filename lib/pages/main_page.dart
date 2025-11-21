import 'package:file_writer/models/theme_provider.dart';
import 'package:file_writer/services/file_service.dart';
import 'package:file_writer/widgets/header_and_counter_widgets.dart';
import 'package:file_writer/widgets/text_conteiner_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _counter = 0;
  String _fileContent = 'The file is empty. Click the button to start recording.';
  bool _isLoading = false;

  Future<void> _handleButtonPress() async {
    setState(() {
      _isLoading = true;
      _counter++;
    });

    try {      
      final String content = 'hello world $_counter\n';

      await FileService.writeToFile(content);

      final String updatedContent = await FileService.readFile();
      
      setState(() {
        _fileContent = updatedContent;
      });
    } catch (e) {
      setState(() {
        _fileContent = 'Error: $e\n\nThis is normal on Windows/Android.\nOn iOS it will work with native code.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: Center(
          child: Container(
            width: MediaQuery.of(context).size.width * 0.85,
            height: MediaQuery.of(context).size.height * 0.50,
            decoration: BoxDecoration(
              color: themeProvider.isDarkMode ? Colors.white.withAlpha(30) : Colors.black.withAlpha(20),
              borderRadius: BorderRadius.circular(15),             
              border: Border.all(
                color: Colors.grey.withAlpha(100),
                width: 1.5,
                style: BorderStyle.solid,
              ),
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

                // Заголовок и счётчик
                HeaderAndCounterWidgets(counter: _counter,),

                SizedBox(height: 15),

                // Кнопка
                ElevatedButton(
                  onPressed: _isLoading ? null : _handleButtonPress,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: _isLoading 
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            ),
                            SizedBox(width: 10),
                            Text('Record...'),
                          ],
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Write to file',style: TextStyle(color: Colors.white, fontSize: 16),),
                          ],
                        ),
                ),

                SizedBox(height: 30),

                // Область вывода текста
                TextConteinerWidget(fileContent: _fileContent),

                SizedBox(height: 20),
              ],
            ),
          ),
        )      
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          themeProvider.toggleTheme();
        },
        backgroundColor: themeProvider.isDarkMode ? Colors.black : Colors.grey,
        child: Consumer<ThemeProvider>(
          builder: (context, themeProvider, child) {
            return Icon(
              themeProvider.isDarkMode ? Icons.wb_sunny : Icons.nights_stay,
              color: themeProvider.isDarkMode ? Colors.white : Colors.black,
            );
          },
        ),
      ),
    );
  }
}