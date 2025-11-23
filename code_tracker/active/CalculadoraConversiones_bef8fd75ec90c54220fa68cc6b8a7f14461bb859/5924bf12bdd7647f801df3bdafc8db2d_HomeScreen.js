ÎMimport { useNavigation } from '@react-navigation/native';
import { useState } from "react";
import {
  Alert,
  Linking,
  ScrollView,
  StyleSheet,
  Text,
  TextInput,
  TouchableOpacity,
  View,
} from "react-native";
import { saveConversion } from '../utils/storage';

export default function HomeScreen({ route }) {
  const navigation = useNavigation();
  const { user } = route.params || {};

  const [tipo, setTipo] = useState("Longitud");
  const [de, setDe] = useState("CentÃ­metros");
  const [a, setA] = useState("Metros");
  const [valor, setValor] = useState("");
  const [resultado, setResultado] = useState(null);

  const unidades = {
    Longitud: ["CentÃ­metros", "Metros", "KilÃ³metros", "Pulgadas", "Pies", "Yardas"],
    Volumen: ["Mililitros", "Litros", "Galones"],
    Temperatura: ["Celsius", "Fahrenheit", "Kelvin"],
  };

  const conversiones = {
    CentÃ­metros: 0.01,
    Metros: 1,
    KilÃ³metros: 1000,
    Pulgadas: 0.0254,
    Pies: 0.3048,
    Yardas: 0.9144,
    Mililitros: 0.001,
    Litros: 1,
    Galones: 3.785,
  };

  const convertirTemperatura = (valor, de, a) => {
    let celsius;
    // 1. Convertir a Celsius
    if (de === "Celsius") celsius = valor;
    else if (de === "Fahrenheit") celsius = (valor - 32) * 5 / 9;
    else if (de === "Kelvin") celsius = valor - 273.15;

    // 2. Convertir de Celsius a destino
    if (a === "Celsius") return celsius;
    if (a === "Fahrenheit") return (celsius * 9 / 5) + 32;
    if (a === "Kelvin") return celsius + 273.15;
    return celsius;
  };

  const convertir = async () => {
    if (!valor) {
      Alert.alert("Error", "Ingresa un valor para convertir");
      return;
    }

    let resultadoConvertido;
    const val = parseFloat(valor);

    if (tipo === "Temperatura") {
      resultadoConvertido = convertirTemperatura(val, de, a);
    } else {
      // LÃ³gica existente para Longitud y Volumen
      resultadoConvertido = (val * conversiones[de]) / conversiones[a];
    }

    // Usamos parseFloat para quitar ceros innecesarios (ej: "1.5000" -> 1.5)
    const resultadoFinal = parseFloat(resultadoConvertido.toFixed(4));
    setResultado(resultadoFinal);

    // Guardar en historial si hay usuario
    if (user && user.name) {
      const conversionData = {
        date: new Date().toISOString(),
        type: tipo,
        from: de,
        to: a,
        value: valor,
        result: resultadoFinal
      };
      await saveConversion(user.name, conversionData);
    }
  };

  const handleDonation = () => {
    // Enlace proporcionado por el usuario
    const paypalUrl = "https://www.paypal.com/qrcodes/p2pqrc/KTCHNZ3EGG2VL";
    Linking.openURL(paypalUrl).catch(err => console.error("Error abriendo PayPal", err));
  };

  return (
    <ScrollView style={styles.container} keyboardShouldPersistTaps="handled">
      <View style={styles.header}>
        <Text style={styles.headerTitle}>ğŸŒ Calculadora</Text>
        {user ? (
          <TouchableOpacity onPress={() => navigation.navigate('History', { user })} style={styles.historyButton}>
            <Text style={styles.historyButtonText}>Historial</Text>
          </TouchableOpacity>
        ) : (
          <TouchableOpacity onPress={() => navigation.replace('Login')} style={styles.loginButton}>
            <Text style={styles.loginButtonText}>Login</Text>
          </TouchableOpacity>
        )}
      </View>

      <View style={styles.userInfo}>
        {user && <Text style={styles.welcomeText}>Hola, {user.name || "Usuario"}</Text>}
      </View>

      <View style={styles.card}>
        <Text style={styles.title}>Tipo de ConversiÃ³n</Text>
        <View style={styles.toggleContainer}>
          {["Longitud", "Volumen", "Temperatura"].map((item) => (
            <TouchableOpacity
              key={item}
              style={[styles.toggleButton, tipo === item && styles.activeToggle]}
              onPress={() => {
                setTipo(item);
                // Resetear unidades al cambiar tipo para evitar errores
                setDe(unidades[item][0]);
                setA(unidades[item][1] || unidades[item][0]);
              }}
            >
              <Text
                style={[
                  styles.toggleText,
                  tipo === item && styles.activeToggleText,
                ]}
              >
                {item}
              </Text>
            </TouchableOpacity>
          ))}
        </View>
      </View>

      <View style={styles.card}>
        <Text style={styles.title}>De:</Text>
        <View style={styles.unitContainer}>
          {unidades[tipo].map((unidad) => (
            <TouchableOpacity
              key={unidad}
              style={[styles.unitButton, de === unidad && styles.activeUnit]}
              onPress={() => setDe(unidad)}
            >
              <Text
                style={[
                  styles.unitText,
                  de === unidad && styles.activeUnitText,
                ]}
              >
                {unidad}
              </Text>
            </TouchableOpacity>
          ))}
        </View>

        <Text style={styles.title}>A:</Text>
        <View style={styles.unitContainer}>
          {unidades[tipo].map((unidad) => (
            <TouchableOpacity
              key={unidad}
              style={[styles.unitButton, a === unidad && styles.activeUnit]}
              onPress={() => setA(unidad)}
            >
              <Text
                style={[
                  styles.unitText,
                  a === unidad && styles.activeUnitText,
                ]}
              >
                {unidad}
              </Text>
            </TouchableOpacity>
          ))}
        </View>

        <TextInput
          placeholder="Ingresa el valor"
          keyboardType="numeric"
          value={valor}
          onChangeText={setValor}
          style={styles.input}
        />

        <TouchableOpacity style={styles.button} onPress={convertir}>
          <Text style={styles.buttonText}>Convertir</Text>
        </TouchableOpacity>

        {resultado !== null && (
          <View style={styles.resultBox}>
            <Text style={styles.resultText}>
              Resultado:{" "}
              <Text style={{ fontWeight: "bold", color: "#00796b" }}>
                {resultado}
              </Text>
            </Text>
          </View>
        )}
      </View>

      <View style={styles.footer}>
        <TouchableOpacity onPress={handleDonation} style={styles.donateButton}>
          <Text style={styles.footerText}>
            ğŸ’– ApÃ³yanos con una donaciÃ³n en PayPal
          </Text>
        </TouchableOpacity>
      </View>
    </ScrollView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: "#f9f9f9" },
  header: {
    backgroundColor: "#4CAF50",
    paddingVertical: 20,
    paddingHorizontal: 20,
    flexDirection: "row",
    justifyContent: "space-between",
    alignItems: "center",
    borderBottomLeftRadius: 25,
    borderBottomRightRadius: 25,
    shadowColor: "#000",
    shadowOpacity: 0.2,
    shadowOffset: { width: 0, height: 3 },
    paddingTop: 50, // Para status bar
  },
  headerTitle: { color: "#fff", fontSize: 20, fontWeight: "bold" },
  historyButton: {
    backgroundColor: 'rgba(255,255,255,0.2)',
    padding: 8,
    borderRadius: 15,
  },
  historyButtonText: { color: "#fff", fontWeight: "bold", fontSize: 12 },
  loginButton: {
    backgroundColor: 'rgba(255,255,255,0.2)',
    padding: 8,
    borderRadius: 15,
  },
  loginButtonText: { color: "#fff", fontWeight: "bold", fontSize: 12 },
  userInfo: {
    alignItems: 'center',
    marginTop: 10,
  },
  welcomeText: {
    color: '#555',
    fontSize: 14,
  },
  card: {
    backgroundColor: "#fff",
    margin: 15,
    padding: 15,
    borderRadius: 15,
    shadowColor: "#000",
    shadowOpacity: 0.1,
    shadowOffset: { width: 0, height: 2 },
    elevation: 4,
  },
  title: { fontSize: 16, fontWeight: "600", color: "#333", marginBottom: 8 },
  toggleContainer: { flexDirection: "row", flexWrap: "wrap", justifyContent: "center", gap: 10 },
  toggleButton: {
    paddingVertical: 8,
    paddingHorizontal: 15,
    borderRadius: 20,
    backgroundColor: "#eee",
  },
  activeToggle: { backgroundColor: "#4CAF50" },
  toggleText: { color: "#333", fontWeight: "500" },
  activeToggleText: { color: "#fff" },
  unitContainer: {
    flexDirection: "row",
    flexWrap: "wrap",
    justifyContent: "center",
    gap: 10,
    marginBottom: 10,
  },
  unitButton: {
    backgroundColor: "#eee",
    paddingVertical: 6,
    paddingHorizontal: 12,
    borderRadius: 20,
  },
  activeUnit: { backgroundColor: "#4CAF50" },
  unitText: { color: "#333" },
  activeUnitText: { color: "#fff" },
  input: {
    backgroundColor: "#f2f2f2",
    borderRadius: 10,
    padding: 10,
    marginTop: 10,
    fontSize: 16,
  },
  button: {
    backgroundColor: "#4CAF50",
    paddingVertical: 12,
    borderRadius: 25,
    marginTop: 15,
  },
  buttonText: { color: "#fff", fontSize: 16, fontWeight: "bold", textAlign: "center" },
  resultBox: {
    backgroundColor: "#E8F5E9",
    borderRadius: 10,
    padding: 10,
    marginTop: 10,
  },
  resultText: { fontSize: 16, color: "#333", textAlign: "center" },
  footer: { padding: 20, alignItems: "center" },
  donateButton: {
    backgroundColor: '#FFC439',
    paddingVertical: 10,
    paddingHorizontal: 20,
    borderRadius: 25,
    shadowColor: "#000",
    shadowOpacity: 0.1,
    shadowOffset: { width: 0, height: 2 },
    elevation: 3,
  },
  footerText: { fontSize: 14, color: "#333", textAlign: "center", fontWeight: "bold" },
}); *cascade08!*cascade08!% *cascade08%A*cascade08At *cascade08t€*cascade08€¡ *cascade08¡¡*cascade08¡¡*cascade08¡£ *cascade08
£É ÉÉ*cascade08ÉÉ*cascade08
Éƒ ƒƒ*cascade08ƒƒ*cascade08
ƒ² ²‰ *cascade08‰‹‹‘ *cascade08‘““ *cascade08ŸŸ  *cascade08 Å *cascade08Åé*cascade08éì *cascade08ìííî*cascade08îñ *cascade08ñòò *cascade08’’“ *cascade08“Ò *cascade08ÒÓÓ× *cascade08×Ù*cascade08ÙÚÚå *cascade08åççè*cascade08èá *cascade08áåå *cascade08*cascade08*cascade08ŸŸ§ *cascade08§¨¨Ã *cascade08ÃÅÅÌ *cascade08ÌÎÎ± *cascade08
±² ²¼ *cascade08¼½½ğ *cascade08ğğ*cascade08ğğ*cascade08ğ÷ *cascade08÷ø*cascade08øúú• *cascade08•——˜ *cascade08˜¡ *cascade08
¡· ·Â *cascade08Âøøş *cascade08şŸ!Ÿ!®! *cascade08®!İ%İ%©& *cascade08©&ª&*cascade08ª&¬&¬&Õ& *cascade08Õ&×&×&Ú& *cascade08Ú&Ü&Ü&ï& *cascade08ï&ñ&ñ&ò&*cascade08ò&‰' *cascade08‰'Š' *cascade08Š'™' *cascade08™'›'›'­' *cascade08­'¯'¯'è' *cascade08è'é'*cascade08é'ö' *cascade08ö'ø'ø'ü' *cascade08ü'ı'ı'ş' *cascade08ş'‰( *cascade08‰(Š(Š(( *cascade08(((›( *cascade08›((*cascade08(§( *cascade08§(¨(¨(©(*cascade08©(´( *cascade08´(µ(µ(¾( *cascade08¾(À(À(ß( *cascade08ß(à(à(è( *cascade08è(é(é(î( *cascade08î(ğ(ğ(õ( *cascade08õ(ö(*cascade08ö() *cascade08)ƒ)ƒ)¯) *cascade08¯)±)±)¶) *cascade08¶)·) *cascade08·)Ü) *cascade08Ü)İ)*cascade08İ)ä) *cascade08ä)æ)æ)‰* *cascade08‰*‹*‹*”* *cascade08”*•* *cascade08•*³* *cascade08³*´**cascade08´*¶*¶*Ä* *cascade08Ä*Æ*Æ*È**cascade08È*+ *cascade08+ + +È+ *cascade08È+Ê+Ê+Í+ *cascade08Í+Ï+Ï+Ğ+ *cascade08Ğ+â+ *cascade08â+ã+ã+ï+ *cascade08ï+ñ+*cascade08ñ+ò+ò+ü+ *cascade08ü+ş+ş+€,*cascade08€, , *cascade08 ,¢,¢,è, *cascade08è,ê,ê,î, *cascade08î,ï,ï,ù, *cascade08ù,û,*cascade08û,ü,ü,ÿ, *cascade08ÿ,--ƒ-*cascade08ƒ-¤- *cascade08¤-¥- *cascade08¥-§-§-°- *cascade08°-²-²-Ñ- *cascade08Ñ-Ó-*cascade08Ó-Ù- *cascade08Ù-Û-Û-à- *cascade08à-â-â-æ- *cascade08æ-è-*cascade08è-ó- *cascade08ó-õ-*cascade08õ-ù- *cascade08ù-û-û-‡. *cascade08‡.‰.‰.·. *cascade08·.¹.*cascade08¹.».».Ó. *cascade08Ó.Õ.Õ.ô. *cascade08ô.ö.ö./ *cascade08///˜/ *cascade08˜/™/™/´/ *cascade08´/µ/ *cascade08µ/·/·/½/ *cascade08½/¾/¾/Ä/ *cascade08Ä/Å/Å/‹0 *cascade08‹000¿0 *cascade08¿0À0À0Ä0 *cascade08Ä0Æ0*cascade08Æ0Ç0Ç0ä0 *cascade08ä0æ0 *cascade08æ0ç0ç0ñ0 *cascade08ñ0ú0*cascade08ú0€1 *cascade08€1†1†1«1 *cascade08«1¯1¯1±1*cascade08±1µ1 *cascade08µ1·1·1Ù1 *cascade08Ù1Ş1Ş1æ1 *cascade08æ1ç1ç1ø1 *cascade08ø1ş1ş1¿2 *cascade08¿2Á2*cascade08Á2É2 *cascade08É2Ï2Ï2Ü2 *cascade08Ü2Ş2Ş2æ2 *cascade08æ2ê2ê2ó2 *cascade08ó2÷2÷2ı2 *cascade08ı2ÿ2ÿ2ˆ3 *cascade08ˆ3‰3 *cascade08‰3Œ3 *cascade08Œ3’3’3›3 *cascade08›33*cascade083£3£3§3 *cascade08§3©3©3«3*cascade08«3º3 *cascade08º3¾3¾3Ü3 *cascade08Ü3à3à3â3 *cascade08â3ä3*cascade08ä3æ3 *cascade08æ3í3*cascade08í3î3 *cascade08î3ó3*cascade08ó3ô3 *cascade08ô34*cascade0844 *cascade0844*cascade084Ÿ4 *cascade08Ÿ4¡4*cascade08¡4£4 *cascade08£4¦4*cascade08¦4§4 *cascade08§4©4*cascade08©4­4 *cascade08­4°4°4±4 *cascade08±4¶4 *cascade08¶4·4·4»4*cascade08»4½4 *cascade08½4¾4*cascade08¾4¿4 *cascade08¿4Á4*cascade08Á4Â4 *cascade08Â4È4*cascade08È4Ë4 *cascade08Ë4Î4*cascade08Î4Ñ4 *cascade08Ñ4Ò4*cascade08Ò4Ó4 *cascade08Ó4Ô4*cascade08Ô4Õ4 *cascade08Õ4Ù4*cascade08Ù4İ4İ4ğ4*cascade08ğ4ñ4 *cascade08ñ4ò4*cascade08ò4õ4 *cascade08õ4÷4*cascade08÷4…5 *cascade08…55*cascade085‘5 *cascade08‘5“5“5•5*cascade08•5™5 *cascade08™5›5›5¤5 *cascade08¤5¨5¨5Á5 *cascade08Á5Ã5*cascade08Ã5Ç5Ç5Î5 *cascade08Î5Ô5 *cascade08Ô5ã5 *cascade08ã5å5 *cascade08å5’6 *cascade08’6”6 *cascade08”6 6 *cascade08 6¡6¡6Ö6 *cascade08Ö6Ú6 *cascade08Ú6ù6 *cascade08ù6û6 *cascade08û6”7 *cascade08”7•7 *cascade08•7°7 *cascade08°7±7 *cascade08±7É7 *cascade08É7Ì7*cascade08Ì7ñ7 *cascade08ñ7ò7 *cascade08ò7Š8 *cascade08Š88*cascade088Í8 *cascade08Í8Ğ8*cascade08Ğ8æ8 *cascade08æ8ê8*cascade08ê8€9 *cascade08€9ƒ9 *cascade08ƒ9’9 *cascade08’9“9“9®9 *cascade08®9¯9*cascade08¯9é9 *cascade08é9ê9ê9²: *cascade08²:µ: *cascade08µ:á: *cascade08á:ã:*cascade08ã:ò: *cascade08ò:õ: *cascade08õ:¥; *cascade08¥;¦;¦;®< *cascade08®<°<*cascade08°<İ< *cascade08İ<Ş<Ş<¼= *cascade08¼=½= *cascade08½=ü= *cascade08ü=ı= *cascade08ı=•> *cascade08•>—> *cascade08—> > *cascade08 >¤> *cascade08¤>¾> *cascade08¾>À>*cascade08À>Ò> *cascade08Ò>Ó> *cascade08Ó>â> *cascade08â>å>*cascade08å>ú> *cascade08ú>? *cascade08? ? *cascade08 ?¡?*cascade08¡?¢? *cascade08¢?¾? *cascade08¾?¿?¿?À? *cascade08À?Á? *cascade08Á?Ş? *cascade08Ş?ß? *cascade08ß?ú? *cascade08ú?û?û?‚@ *cascade08‚@ƒ@ *cascade08ƒ@Ó@ *cascade08Ó@Ô@Ô@¥A *cascade08¥AªA *cascade08ªA°A*cascade08°A³A *cascade08³AêA *cascade08êAëA *cascade08ëA¶B *cascade08¶B·B·BÖB *cascade08ÖBØB*cascade08ØBåB *cascade08åBæBæBŒC *cascade08ŒCC*cascade08C C *cascade08 C¡C¡C³C *cascade08³CµC*cascade08µCåC *cascade08åCæC *cascade08æC›D *cascade08›DœD *cascade08œD¾D *cascade08¾D¿D *cascade08¿DÖD *cascade08ÖDØD*cascade08ØDòD *cascade08òDóD *cascade08óDŒE *cascade08ŒEE*cascade08EE *cascade08E§E *cascade08§E¨E *cascade08¨EÓE *cascade08ÓEÔEÔEóE *cascade08óEõE *cascade08õE€F *cascade08€FFF¦F *cascade08¦F§F§FÇF *cascade08ÇFÉF*cascade08ÉFıF *cascade08ıFÿF*cascade08ÿFG *cascade08GG *cascade08G¥G *cascade08¥G§G*cascade08§G¼G *cascade08¼G¾G *cascade08¾GíG *cascade08íGîG *cascade08îG†H *cascade08†HˆH*cascade08ˆHH *cascade08HŸH *cascade08ŸH°H *cascade08°H±H *cascade08±HµH *cascade08µH·H*cascade08·HÄH *cascade08ÄHÅHÅHŸI *cascade08ŸI¢I*cascade08¢IÂI *cascade08ÂIÃI *cascade08ÃIÖI *cascade08ÖIØI*cascade08ØI‚J *cascade08‚JƒJ*cascade08ƒJ„J *cascade08„J‘J *cascade08‘J’J’JÇJ *cascade08ÇJÉJ*cascade08ÉJÒJ *cascade08ÒJÓJÓJùJ *cascade08ùJûJ*cascade08ûJ­K *cascade08­K¯K*cascade08¯KÊK *cascade08ÊKËK *cascade08ËKãK *cascade08ãKåK*cascade08åKıK *cascade08ıKşK *cascade08şK–L *cascade08–L˜L*cascade08˜LÀL *cascade08ÀLÁLÁLÙL *cascade08ÙLÛL*cascade08ÛLİL*cascade08İLìL *cascade08ìLîL*cascade08îLòL *cascade08òLôL*cascade08ôLM *cascade08M‚M‚MM *cascade08MM*cascade08M™M *cascade08™MœM*cascade08œM±M *cascade08±MÅM*cascade08ÅMÎM *cascade08"(bef8fd75ec90c54220fa68cc6b8a7f14461bb8592Tfile:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones/src/screens/HomeScreen.js::file:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones