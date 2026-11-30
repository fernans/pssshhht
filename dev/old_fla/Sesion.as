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
			// Global.main.gotoEstado(Estado.REGISTRO);
		}
		
		private function principalEntrar(e:Event=null) {
			var temp:Number=Number(tId.text);
			if (!isNaN(temp)) {
				// iniciar sesion con este id
				var u:Usuario=new Usuario();	// crear nuevo instancia de usuario (vacio)
				u.id=temp;
				Global.usuario=u;		// registrar como usuario activo (en Global)
				Global.usuario.save();	// almacenar para futuros inicios
				Global.push_register();	// registrar tag ID para poder recibir sus push'es
				
				// sesion iniciada
				// saltar a "Landing Page" Amigos
				Global.main.gotoEstado(Estado.AMIGOS);
			}
		}
		
		//---------------------------------------------------------------------------
		
	}
	
}
