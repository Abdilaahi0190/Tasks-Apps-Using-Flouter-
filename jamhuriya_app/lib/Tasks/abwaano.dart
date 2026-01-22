import 'package:flutter/material.dart';

class PoemPage extends StatelessWidget {
  const PoemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> abwaans = [
      {
        "name": "Hadraawi",
        "description":
            "Abwaan caan ah oo Soomaaliyeed, loo yaqaan murti iyo gabayo qoto dheer oo nolosha iyo dadka ka hadla.",
        "poem":
            "Qorraxdu si tartiib ah bay u soo baxdaa,\nRiyihii hurdada bay ku shubtaa neecaw cusub.",
      },
      {
        "name": "Gariye",
        "description":
            "Abwaan hal-abuur leh oo caan ku ahaa qaabka iyo laxanka gabayada Soomaaliyeed.",
        "poem":
            "Ereyadu waa webiyo soconaya,\nWaxay qaabeeyaan fikirka bini’aadamka,\nIyagoo aan marna istaagin safarkooda.",
      },
      {
        "name": "Elmi Boodhari",
        "description":
            "Abwaan jacaylka lagu xasuusto, caan ku ahaa gabayo qalbiga taabanaya oo uu ku cabbirayay jacayl dhab ah.",
        "poem":
            "Magacaagaa wadnahayga garaacaya,\nSida hirarka badweynta oo gurigoodii ku laabanaya.",
      },
      {
        "name": "Faarax Nuur",
        "description":
            "Mid ka mid ah abwaannadii hore ee Soomaaliyeed ee saameynta weyn ku yeeshay hal-abuurka casriga ah.",
        "poem":
            "Xigmaddii hore weli way hadlaysaa,\nWaxay hoggaamisaa tallaabooyinkeenna berri.",
      },
      {
        "name": "Amina Abdullahi",
        "description":
            "Abwaan casri ah oo diiradda saarta aqoonsiga, geesinimada, iyo adkaysiga dumarka Soomaaliyeed.",
        "poem":
            "Dabaylaha ayaan la kacaa,\nSheekooyin aan la sheegin bay qaadayaan,\nLaakiin aan la jebin.",
      },
      {
        "name": "Muuse Galaal",
        "description":
            "Abwaan iyo qoraa caan ah oo door weyn ku lahaa qorista iyo ilaalinta afka iyo dhaqanka Soomaaliyeed.",
        "poem":
            "Afkayga waa hanti,\nErey kastaa waa laan nolosheyda ka mid ah,\nWaxaan ku xafidayaa daahirka dadkayga.",
      },
      {
        "name": "Cabdiraxmaan Abees",
        "description":
            "Abwaan casri ah oo gabayadiisu ka hadlaan caddaalad, jacayl, iyo rajo Soomaaliyeed.",
        "poem":
            "Markaan hal-abuurka daayo,\nWuxuu qalbigaygu dareemaa faaruq,\nGabayguna waa codkayga labaad.",
      },
      {
        "name": "Saado Cali Warsame",
        "description":
            "Abwaan, fannaanad, iyo halyeeyad Soomaaliyeed oo suugaanteedu xambaarsan tahay wadaninimo iyo dhiirrigelin dumar.",
        "poem":
            "Koboca iyo qarannimada,\nWaxay ka bilaabataa hooyada,\nDumarku waa iftiinka bulshada.",
      },
      {
        "name": "Xasan Daahir Ismaaciil (Weedhsame)",
        "description":
            "Abwaan casri ah oo caan ku ah gabayo falsafad iyo siyaasadeed, isla markaana dareen wadaniyadeed leh.",
        "poem":
            "Runta aanan sheegin,\nWaa sida geed aan biyo helin,\nMarkaan hadlo, waa roobka fikirka.",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Abwaanada Soomaaliyeed",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 4,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF3E5F5), Color(0xFFEDE7F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: abwaans.length,
          itemBuilder: (context, index) {
            final abwaan = abwaans[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AbwaanDetailPage(
                      name: abwaan["name"]!,
                      description: abwaan["description"]!,
                      poem: abwaan["poem"]!,
                    ),
                  ),
                );
              },
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 6,
                margin: const EdgeInsets.only(bottom: 16),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  leading: CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.deepPurple.shade200,
                    child: Text(
                      abwaan["name"]![0],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  title: Text(
                    abwaan["name"]!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.deepPurple,
                    ),
                  ),
                  subtitle: Text(
                    abwaan["description"]!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.black87),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class AbwaanDetailPage extends StatelessWidget {
  final String name;
  final String description;
  final String poem;

  const AbwaanDetailPage({
    super.key,
    required this.name,
    required this.description,
    required this.poem,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              description,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "Gabay Caan ah",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple.shade100),
              ),
              child: Text(
                poem,
                style: const TextStyle(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  height: 1.6,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 40),
            Center(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 18,
                ),
                label: const Text(
                  "Back to List",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
