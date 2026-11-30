package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.display.Loader;
	import flash.display.LoaderInfo;
	import flash.net.URLRequest;
	import flash.net.URLRequestMethod;
	import flash.net.navigateToURL;
	import flash.events.MouseEvent;
	import flash.text.TextField;
	import flash.text.TextFieldType;
	import flash.events.KeyboardEvent;
	import flash.events.SoftKeyboardEvent;
	import flash.ui.Keyboard;
	import flash.display.InteractiveObject;
	import flash.display.Bitmap;
	import flash.display.BitmapData;
	import flash.text.TextFormat;
	
	public class Sesion extends MovieClip {
		
		public var estado:Estado=null;
		
		
		public function Sesion() {
			// constructor code
			stop();
			estado=Estado.SESION;
		}
		
		public function show() {
			gotoEstado(estado);
			// actualizar/area
			Global.main.contentArea.resize();
		}
		
		private function gotoEstado(e:Estado=null) {
			if (e==null) return;
			estado=e;
			switch(e) {
				case Estado.SESION:
					sesionPrincipal();
					break;
				case Estado.SESION_NUEVO:
					sesionNuevo();
					break;
				case Estado.SESION_CONTACTOS:
					sesionContactos();
					break;
				default: break;
			}
		}
		
		public function refresh() {
			gotoEstado(estado);
		}
		
		//-------------------------------------------------------------------- PRINCIPAL
		
		private function sesionPrincipal() {
			gotoAndStop("principal");
			
			bEntrar.addEventListener(MouseEvent.CLICK, principalEntrar);
			bRecordar.addEventListener(MouseEvent.CLICK, principalRecordar);
			bNuevo.addEventListener(MouseEvent.CLICK, principalNuevo);
		}
		
		private function principalEntrar(e:Event=null) {
			
			if (tUser.text=="") {
				Global.mensajes.alerta("Debe introducir su Nick");
				return;
			}
			if (tPass.text=="") {
				Global.mensajes.alerta("Debe introducir su Password");
				return;
			}
			
			// enviar peticion al servidor, validando el usuario
			Global.request("usuario_identificar.php",{usuario_nick:tUser.text, usuario_pass:tPass.text},principalEntrarOk);
		}
		private function principalEntrarOk(result:Object=null) {
			// usuario valido
				// iniciar sesion con este id
				var u:Usuario=new Usuario(result.data);	// crear nuevo instancia de usuario (vacio)
				trace("Usuario Identificado: id="+u.id);
				Global.usuario=u;		// registrar como usuario activo (en Global)
				Global.usuario.save();	// almacenar para futuros inicios
				Global.push_register();	// registrar tag ID para poder recibir sus push'es
				// sesion iniciada
				// saltar a "Landing Page" Amigos
				Global.main.gotoEstado(Estado.AMIGOS);
		}
		
		
		private function principalRecordar(e:Event=null) {
			if (tUser.text=="") {
				Global.mensajes.alerta("Introduzca su Nick");
			} else {
				// enviar peticion la servidor, para recordar su password
				Global.request("usuario_recordar.php",{usuario_nick:tUser.text},principalRecordarOk);
			}
		}
		private function principalRecordarOk(result:Object=null) {
			Global.mensajes.alerta("Se le enviará un SMS con su Password");
		}
		
		
		private function principalNuevo(e:Event=null) {
			if (tUser.text=="") {
				Global.mensajes.alerta("Deberá escoger un Nick");
				return;
			}
			if (tPass.text=="") {
				Global.mensajes.alerta("Deberá escoger una Password");
				return;
			}
			
			// enviar peticion al servidor, para comprobar si el nick está disponible
			Global.request("usuario_comprobarNick.php",{usuario_nick:tUser.text},principalNuevoOk);
			
		}
		private function principalNuevoOk(result:Object=null) {
			if (result.data.libre) {
				// nick disponible... continua a panel de registro
				tempPass=tPass.text;
				tempUser=new Usuario({nick:tUser.text});
				gotoEstado(Estado.SESION_NUEVO);
			} else {
				Global.mensajes.alerta("El Nick indicado no está disponible");
			}
		}
		
		//-------------------------------------------------------------------- SESION NUEVO
		private var tempUser:Usuario=null;
		private var tempPass:String=null;
		private var lastCode:String=null;
		private function sesionNuevo() {
			gotoAndStop("telefono");
			
			lastCode=null;
			bCodigo.addEventListener(MouseEvent.CLICK, sesionTelefonoCodigo);
			bValidar.addEventListener(MouseEvent.CLICK, sesionTelefonoValidar);
			bCancelar.addEventListener(MouseEvent.CLICK, sesionTelefonoCancelar);
		}
		
		private function sesionTelefonoCancelar(e:Event=null) {
			Global.pickerDialog("El usuario no quedará registrado.\n¿Seguro que quiere cancelar?",["No","Si"],sesionTelefonoCancelarOk);
		}
		private function sesionTelefonoCancelarOk(opcion:Number=0) {
			if (opcion==1) {
				// se anula la creación del usuario
				tempPass=null;
				tempUser=null;
				gotoEstado(Estado.SESION);
			}
		}
		
		
		private function sesionTelefonoCodigo(e:Event=null) {
			if (tTelefono.text=="") {
				Global.mensajes.alerta("Debe introducir su número de telefono");
				return;
			}
			// enviar peticion al servidor para recibir un codigo
			Global.request("usuario_codigo.php",{usuario_telefono:tTelefono.text},sesionTelefonoCodigoOk);
		}
		private function sesionTelefonoCodigoOk(result:Object=null) {
			lastCode=result.data.codigo;
		}
		
		private function sesionTelefonoValidar(e:Event=null) {
			if (lastCode==null) {
				Global.mensajes.alerta("Debe solicitar un Codigo");
				return;
			}
			if (tCodigo.text=="") {
				Global.mensajes.alerta("Debe introducir el codigo recibido por SMS");
				return;
			}
			if (tCodigo.text!=lastCode) {
				Global.mensajes.alerta("El Codigo introducido no es correcto");
				return;
			}
			
			// codigo validado
			// guardo el telefono en el usuario que se está creando
			tempUser.telefono=tTelefono.text;

			// continuo a solicitar acceso a los contactos
			gotoEstado(Estado.SESION_CONTACTOS);
		}
		
		//-------------------------------------------------------------------- SESION CONTACTOS
		import pl.mllr.extensions.contactEditor.ContactEditor;
		
		private function sesionContactos() {
			gotoAndStop("contactos");
			
			//bVolver.addEventListener(MouseEvent.CLICK, contactosVolver);
			// Global.main.gotoEstado(Estado.REGISTRO);
			
			// leer contactos
			var contacts:ContactEditor=new ContactEditor();
			trace("contactEditor creado");
			/*
			var contactsList:Array=contacts.getContacts();
			for (var i:int=0;i<contactsList.length;i++) {
				trace(contactsList[i]);
			}
			//*/
			
			var numContacts:int=0;
			if (contacts.hasPermission()) {
				numContacts=contacts.getContactCount();
				trace("numContacts = "+numContacts);
			} else {
				trace("sin Permiso");
				numContacts=-1;
			} 
			var tc:TextField=new TextField();
			tc.defaultTextFormat=new TextFormat("Arial", 32, 0xFFFFFF);
			tc.text="numContacts = "+numContacts;
			tc.y=this.height;
			this.addChild(tc);
					
			for (var i:int=0;i<numContacts;i++) {
				var ob:Object=contacts.getContactDetails(i);
				Global.traceObject(ob);
				trace("----- ----- -----");
				/*
				   phones = 670 848 254,670 848 254
				   addresses = 
				   birthdate = null
				   lastname = MotionTimer Electr.
				   compositename = Inco Caldevilla MotionTimer Electr.
				   emails = 
				   name = Inco Caldevilla
				   recordId = 230
				//*/
				if (ob.recordId!=-1) {
					var t:TextField=new TextField();
					t.defaultTextFormat=new TextFormat("Arial", 32, 0xFFFFFF);
					t.text=ob.compositename+"\n"+ob.phones;
					t.y=this.height;
					this.addChild(t);
				}
			}
			Global.main.refresh();
		}
		
		private function contactosVolver(e:Event=null) {
			gotoEstado(Estado.SESION);
		}
		
		//---------------------------------------------------------------------------
		
	}
	
}
