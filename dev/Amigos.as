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
	
	public class Amigos extends MovieClip {
		
		public var estado:Estado=null;
		
		
		public function Amigos() {
			// constructor code
			stop();
			estado=Estado.AMIGOS;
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
				case Estado.AMIGOS:
					Principal();
					break;
				default: break;
			}
		}
		
		public function refresh() {
			gotoEstado(estado);
		}
		
		//-------------------------------------------------------------------- PRINCIPAL
		
		private function Principal() {
			gotoAndStop("principal");
			
			tYourID.appendText(Global.usuario.id.toString());
			
			bEnviar.addEventListener(MouseEvent.CLICK, Enviar);
			bCerrar.addEventListener(MouseEvent.CLICK, Cerrar);
		}
		
		private function Enviar(e:Event=null) {
			var temp:Number=Number(tId.text);
			if (!isNaN(temp)) {
				// enviar push a este id
				trace("   push to id:"+temp);
				Global.push_send(temp,"hola holita");
			}
		}
		
		private function Cerrar(e:Event=null) {
			Global.usuario=Usuario.clear();	// vaciar usario activo (en Global) y de almacenamiento (sesion recordada)
			Global.main.gotoEstado(Estado.SESION);	// volver a preguntar inicio de sesion
		}
		
		//---------------------------------------------------------------------------
		
	}
	
}
