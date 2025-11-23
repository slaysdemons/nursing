ù(import { useNavigation } from '@react-navigation/native';
import { useState } from 'react';
import { Alert, StyleSheet, Text, TextInput, TouchableOpacity, View } from 'react-native';
import { loginUser, registerUser } from '../utils/storage';

export default function LoginScreen() {
    const navigation = useNavigation();
    const [username, setUsername] = useState('');
    const [password, setPassword] = useState('');
    const [isRegistering, setIsRegistering] = useState(false);

    const handleAuth = async () => {
        if (!username || !password) {
            Alert.alert("Error", "Por favor ingresa usuario y contrase√±a");
            return;
        }

        if (isRegistering) {
            const result = await registerUser(username, password);
            if (result.success) {
                Alert.alert("√âxito", "Usuario registrado correctamente. Ahora inicia sesi√≥n.");
                setIsRegistering(false);
            } else {
                Alert.alert("Error", result.message);
            }
        } else {
            const result = await loginUser(username, password);
            if (result.success) {
                // Navegar al Home y pasar el nombre de usuario
                navigation.replace('Home', { user: { name: username } });
            } else {
                Alert.alert("Error", result.message);
            }
        }
    };

    return (
        <View style={styles.container}>
            <View style={styles.card}>
                <Text style={styles.title}>
                    {isRegistering ? "Crear Cuenta" : "Iniciar Sesi√≥n"}
                </Text>
                <Text style={styles.subtitle}>
                    {isRegistering
                        ? "Reg√≠strate para guardar tu historial"
                        : "Ingresa para ver tu historial"}
                </Text>

                <TextInput
                    style={styles.input}
                    placeholder="Usuario"
                    value={username}
                    onChangeText={setUsername}
                    autoCapitalize="none"
                />

                <TextInput
                    style={styles.input}
                    placeholder="Contrase√±a"
                    value={password}
                    onChangeText={setPassword}
                    secureTextEntry
                />

                <TouchableOpacity style={styles.button} onPress={handleAuth}>
                    <Text style={styles.buttonText}>
                        {isRegistering ? "Registrarse" : "Entrar"}
                    </Text>
                </TouchableOpacity>

                <TouchableOpacity onPress={() => setIsRegistering(!isRegistering)}>
                    <Text style={styles.switchText}>
                        {isRegistering
                            ? "¬øYa tienes cuenta? Inicia sesi√≥n"
                            : "¬øNo tienes cuenta? Reg√≠strate"}
                    </Text>
                </TouchableOpacity>

                <TouchableOpacity
                    style={styles.skipButton}
                    onPress={() => navigation.replace('Home', { user: null })}
                >
                    <Text style={styles.skipText}>Continuar sin cuenta</Text>
                </TouchableOpacity>
            </View>
        </View>
    );
}

const styles = StyleSheet.create({
    container: {
        flex: 1,
        backgroundColor: '#f9f9f9',
        justifyContent: 'center',
        alignItems: 'center',
        padding: 20,
    },
    card: {
        backgroundColor: '#fff',
        padding: 30,
        borderRadius: 20,
        width: '100%',
        alignItems: 'center',
        shadowColor: "#000",
        shadowOpacity: 0.1,
        shadowOffset: { width: 0, height: 2 },
        elevation: 5,
    },
    title: {
        fontSize: 28,
        fontWeight: 'bold',
        color: '#333',
        marginBottom: 10,
    },
    subtitle: {
        fontSize: 16,
        color: '#666',
        marginBottom: 20,
        textAlign: 'center',
    },
    input: {
        width: '100%',
        backgroundColor: '#f0f0f0',
        padding: 15,
        borderRadius: 10,
        marginBottom: 15,
        fontSize: 16,
    },
    button: {
        backgroundColor: '#4CAF50',
        paddingVertical: 12,
        paddingHorizontal: 24,
        borderRadius: 25,
        width: '100%',
        alignItems: 'center',
        marginBottom: 15,
    },
    buttonText: {
        color: '#fff',
        fontSize: 16,
        fontWeight: 'bold',
    },
    switchText: {
        color: '#00796b',
        fontSize: 14,
        marginBottom: 15,
    },
    skipButton: {
        marginTop: 20,
        paddingVertical: 12,
        paddingHorizontal: 20,
        borderWidth: 1,
        borderColor: '#ccc',
        borderRadius: 25,
        width: '100%',
        alignItems: 'center',
    },
    skipText: {
        color: '#555',
        fontSize: 16,
        fontWeight: '600',
    },
});
g *cascade08gn*cascade08nÅ *cascade08Åå*cascade08å∫ *cascade08∫æ*cascade08æø *cascade08øƒ*cascade08ƒ≈ *cascade08≈…*cascade08…Ã *cascade08Ãœ*cascade08œ– *cascade08–”*cascade08”’ *cascade08’Ê*cascade08ÊË *cascade08ËÍ*cascade08ÍÎ *cascade08ÎÏ*cascade08ÏÌ *cascade08ÌÓ*cascade08ÓÔ *cascade08ÔÙ*cascade08Ù€ *cascade08€ﬁ*cascade08ﬁË *cascade08ËÎ*cascade08Î¯ *cascade08¯˙*cascade08˙â *cascade08âã*cascade08ãç *cascade08çé*cascade08éè *cascade08èë*cascade08ëì *cascade08ìï*cascade08ïñ *cascade08ñò*cascade08òô *cascade08ôû*cascade08û• *cascade08•®*cascade08®´ *cascade08´Ø*cascade08Øµ *cascade08µ∂*cascade08∂∏ *cascade08∏π*cascade08πª *cascade08ªΩ*cascade08Ωæ *cascade08æ¿*cascade08¿¡ *cascade08¡¬*cascade08¬≈ *cascade08≈«*cascade08«» *cascade08»…*cascade08…– *cascade08–—*cascade08—“ *cascade08“‘*cascade08‘’ *cascade08’÷*cascade08÷ÿ *cascade08ÿŸ*cascade08Ÿ⁄ *cascade08⁄‹*cascade08‹› *cascade08›ﬁ*cascade08ﬁﬂ *cascade08ﬂ·*cascade08·‚ *cascade08‚„*cascade08„Â *cascade08ÂÊ*cascade08ÊÁ *cascade08ÁÎ*cascade08Î˜ *cascade08˜Ñ*cascade08ÑÖ *cascade08Öã*cascade08ãå *cascade08åé*cascade08éè *cascade08èê*cascade08ê• *cascade08•ß*cascade08ß® *cascade08®™*cascade08™´ *cascade08´≠*cascade08≠Ø *cascade08Ø±*cascade08±≤ *cascade08≤µ*cascade08µ∑ *cascade08∑ª*cascade08ªÃ *cascade08Ã–*cascade08–— *cascade08—“*cascade08“” *cascade08”‘*cascade08‘’ *cascade08’÷*cascade08÷◊ *cascade08◊‹*cascade08‹› *cascade08›‡*cascade08‡· *cascade08·Â*cascade08ÂÊ *cascade08ÊÎ*cascade08ÎÏ *cascade08ÏÔ*cascade08ÔÚ *cascade08Úˇ*cascade08ˇÅ *cascade08ÅÑ*cascade08ÑÜ *cascade08Üã*cascade08ãö *cascade08öõ*cascade08õù *cascade08ùû*cascade08û¨ *cascade08¨Æ*cascade08Æ¥ *cascade08¥∑*cascade08∑∏ *cascade08∏Ω*cascade08Ωæ *cascade08æ¬*cascade08¬√ *cascade08√ƒ*cascade08ƒ≈ *cascade08≈…*cascade08…  *cascade08 Ã*cascade08Ã“ *cascade08“⁄*cascade08⁄‡ *cascade08‡Ò*cascade08ÒÚ *cascade08Úı*cascade08ıˆ *cascade08ˆ˜*cascade08˜˚ *cascade08˚Ä*cascade08ÄÅ *cascade08ÅÖ*cascade08ÖÜ *cascade08Üá*cascade08áâ *cascade08âã*cascade08ãå *cascade08åé*cascade08éè *cascade08èî*cascade08î§ *cascade08§ß*cascade08ß® *cascade08®™*cascade08™´ *cascade08´≥*cascade08≥≈ *cascade08≈◊*cascade08◊ÿ *cascade08ÿ›*cascade08›ﬁ *cascade08ﬁ„*cascade08„Ê *cascade08ÊË*cascade08ËÈ *cascade08È*cascade08Ò *cascade08Ò˘*cascade08˘˙ *cascade08˙˚*cascade08˚¸ *cascade08¸˝*cascade08˝˛ *cascade08˛É*cascade08ÉÑ *cascade08Ñâ*cascade08âã *cascade08ãå*cascade08åç *cascade08çñ*cascade08ñ® *cascade08®™*cascade08™´ *cascade08´¨*cascade08¨≠ *cascade08≠Æ*cascade08ÆØ *cascade08Ø∞*cascade08∞≤ *cascade08≤≥*cascade08≥∑ *cascade08∑π*cascade08π∫ *cascade08∫Ω*cascade08Ωæ *cascade08æ¿*cascade08¿Œ *cascade08Œœ*cascade08œ– *cascade08–‘*cascade08‘Ë *cascade08ËÍ*cascade08ÍÎ *cascade08ÎÓ*cascade08ÓÔ *cascade08Ô*cascade08Û *cascade08Û¯*cascade08¯˙ *cascade08˙¸*cascade08¸ˇ *cascade08ˇÇ*cascade08ÇÉ *cascade08Éä*cascade08äã *cascade08ãç*cascade08ç¶ *cascade08¶ß*cascade08ß® *cascade08®¨*cascade08¨≠ *cascade08≠Æ*cascade08Æ¬ *cascade08¬≈*cascade08≈∆ *cascade08∆»*cascade08»— *cascade08—Ÿ*cascade08Ÿ⁄ *cascade08⁄›*cascade08›ﬁ *cascade08ﬁÂ*cascade08ÂÊ *cascade08ÊÁ*cascade08ÁÈ *cascade08ÈÍ*cascade08ÍÎ *cascade08ÎÌ*cascade08Ì˝ *cascade08˝˛*cascade08˛ˇ *cascade08ˇÄ	*cascade08Ä	Å	 *cascade08Å	Ñ	*cascade08Ñ	Ö	 *cascade08Ö	à	*cascade08à	â	 *cascade08â	å	*cascade08å	ç	 *cascade08ç	è	*cascade08è	ê	 *cascade08ê	í	*cascade08í	î	 *cascade08î	ò	*cascade08ò	ø	 *cascade08ø	¿	*cascade08¿	ƒ	 *cascade08ƒ	»	*cascade08»	·	 *cascade08·	Â	*cascade08Â	Ü
 *cascade08Ü
ö
*cascade08ö
©
 *cascade08©
≠
*cascade08≠
Æ
 *cascade08Æ
±
*cascade08±
¬
 *cascade08¬
«
*cascade08«
…
 *cascade08…
À
*cascade08À
Ã
 *cascade08Ã
Õ
*cascade08Õ
Œ
 *cascade08Œ
—
*cascade08—
“
 *cascade08“
‘
*cascade08‘
ÿ
 *cascade08ÿ
È
*cascade08È
Î
 *cascade08Î
˙
*cascade08˙
õ *cascade08õ≤*cascade08≤≥ *cascade08≥µ*cascade08µ∂ *cascade08∂Ω*cascade08Ωæ *cascade08æÀ*cascade08ÀÕ *cascade08Õ÷*cascade08÷◊ *cascade08◊˜*cascade08˜Æ *cascade08ÆΩ*cascade08Ωæ *cascade08æ∆*cascade08∆« *cascade08«»*cascade08»… *cascade08…À*cascade08ÀÃ *cascade08Ãœ*cascade08œ— *cascade08—˙*cascade08˙î *cascade08î„*cascade08„Ä *cascade08ÄØ*cascade08Ø∞ *cascade08∞À*cascade08ÀÃ *cascade08ÃÕ*cascade08ÕŒ *cascade08Œÿ*cascade08ÿŸ *cascade08Ÿı*cascade08ıˆ *cascade08ˆ˜*cascade08˜¯ *cascade08¯œ*cascade08œ– *cascade08–“*cascade08“” *cascade08”‘*cascade08‘’ *cascade08’ä*cascade08äã *cascade08ãê*cascade08ê¥ *cascade08¥÷*cascade08÷ÿ *cascade08ÿŸ*cascade08Ÿ⁄ *cascade08⁄ﬁ*cascade08ﬁ‡ *cascade08‡È*cascade08Èˇ *cascade08ˇÄ*cascade08ÄÇ *cascade08ÇÉ*cascade08ÉÜ *cascade08Üå*cascade08åç *cascade08ç¨*cascade08¨≠ *cascade08≠Æ*cascade08ÆØ *cascade08Ø≥*cascade08≥¥ *cascade08¥µ*cascade08µ∂ *cascade08∂æ*cascade08æ¡ *cascade08¡…*cascade08…” *cascade08”Ê*cascade08Ê *cascade08¥*cascade08¥Ω *cascade08Ω‹*cascade08‹ﬁ *cascade08ﬁÎ*cascade08ÎÏ *cascade08Ïˇ*cascade08ˇô *cascade08ô£*cascade08£§ *cascade08§∞*cascade08∞± *cascade08±¥*cascade08¥µ *cascade08µº*cascade08ºΩ *cascade08Ω√*cascade08√Ÿ *cascade08Ÿ‡*cascade08‡Ú *cascade08Ú€*cascade08€Ü *cascade08Üâ*cascade08âä *cascade08äå*cascade08åí *cascade08íÔ*cascade08Ô˝ *cascade08˝â*cascade08âä *cascade08ä¢*cascade08¢£ *cascade08£ß*cascade08ß® *cascade08®™*cascade08™´ *cascade08´µ*cascade08µ∂ *cascade08∂Ω*cascade08Ωæ *cascade08æ÷*cascade08÷£  *cascade08£ § *cascade08§ “  *cascade08“ Ä!*cascade08Ä!Å! *cascade08Å!Ç!*cascade08Ç!É! *cascade08É!á!*cascade08á!â! *cascade08â!ª!*cascade08ª!º! *cascade08º!ÿ!*cascade08ÿ!Ÿ! *cascade08Ÿ!â"*cascade08â"Ø" *cascade08Ø"±"*cascade08±"≤" *cascade08≤"¥"*cascade08¥"«$ *cascade08«$Ø%*cascade08Ø%’% *cascade08’%Ì%*cascade08Ì%Ù% *cascade08Ù%¸%*cascade08¸%ˇ% *cascade08ˇ%ü&ü&ß& *cascade08ß&∞'*cascade08∞'÷' *cascade08÷'Ÿ'*cascade08Ÿ'' *cascade08'ç(ç(ù( *cascade08"(bef8fd75ec90c54220fa68cc6b8a7f14461bb8592Ufile:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones/src/screens/LoginScreen.js::file:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones