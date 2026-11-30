package  {
	
	import flash.display.MovieClip;
	import flash.events.Event;
	import flash.display.StageAlign;
	import flash.display.StageScaleMode
	import flash.geom.Rectangle;
	import flash.ui.Keyboard;
	import flash.events.KeyboardEvent;
	import flash.desktop.NativeApplication;
	import com.pushwoosh.nativeExtensions.PushNotificationEvent;
	
	public class Pss extends MovieClip {
		
		//public var topBar:TopBar=null;
		public var contentArea:Content=null;
		//public var buttonBar:ButtonBar=null;
		//public var banner:Banner=null;
		
		public function Pss() {
			// constructor code
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
		
		private function init(e:Event) {
			removeEventListener(Event.ADDED_TO_STAGE, init);
			
			stage.align=StageAlign.TOP_LEFT;
			stage.scaleMode=StageScaleMode.NO_SCALE;
			stage.addEventListener(Event.RESIZE, resize);
			
			Global.main=this;
			
			// catch Android BACK button
			NativeApplication.nativeApplication.addEventListener(KeyboardEvent.KEY_DOWN, keyDown, false, 0, true)

			// // PUSHWOOSH
			push_Init();

			this.gotoEstado(Estado.INICIO);
		}
		
		//*
		// ---------------------------------------------------------   PUSHWOOSH   ----------------------------
		public function push_Init() {
			//set push notification callbacks for the plugin
			//var pushwoosh:PushNotification = PushNotification.getInstance();
			Global.pushwoosh.addEventListener(PushNotificationEvent.PERMISSION_GIVEN_WITH_TOKEN_EVENT, push_onToken);
			Global.pushwoosh.addEventListener(PushNotificationEvent.PERMISSION_REFUSED_EVENT, push_onError);
			Global.pushwoosh.addEventListener(PushNotificationEvent.PUSH_NOTIFICATION_RECEIVED_EVENT, push_onPushReceived);
			//Important! must call this functions after callbacks have been set. It will trigger all pending push notifications to be delivered.
			Global.pushwoosh.onDeviceReady();
			//register for push
			Global.pushwoosh.registerForPushNotification();
			
			var pushToken:String = Global.pushwoosh.getPushToken();
			if(pushToken == null)
				trace( "\n Push TOKEN: not registered");
			else
				trace( "\n Registered for pushes: " + Global.pushwoosh.getPushToken() + " ");
			
			trace( "\n Pushwoosh HWID: " + Global.pushwoosh.getPushwooshHWID() + " ");			
		}

		public function push_onToken(e:PushNotificationEvent):void{
			trace("\n PUSH TOKEN: " + e.token + " ");
		}
		public function push_onError(e:PushNotificationEvent):void{
			trace("\n PUSH ERROR: " + e.errorMessage+ " ");
		}
		public function push_onPushReceived(e:PushNotificationEvent):void{
			trace("\n PUSH RECV: " + JSON.stringify(e.parameters) + " ");
			Global.mensajes.alerta(JSON.stringify(e.parameters));
		}
		//*/
		// ---------------------------------------------------------   PUSHWOOSH   ----------------------------
		
		
		
		private function resize(e:Event) {			
			var guiSize:Rectangle = new Rectangle(0, 0, 800, 1200);
			var deviceSize:Rectangle = new Rectangle(0, 0, stage.stageWidth,stage.stageHeight);
			
			var appScale:Number = 1;
			var appSize:Rectangle = guiSize.clone();
			var appLeftOffset:Number = 0;
			var appTopOffset:Number = 0;
			
			// if device is wider than GUI's aspect ratio, height determines scale
			if ((deviceSize.width/deviceSize.height) > (guiSize.width/guiSize.height)) {
				appScale = deviceSize.height / guiSize.height;
			}
			// if device is taller than GUI's aspect ratio, width determines scale
			else {
				appScale = deviceSize.width / guiSize.width;
			}
			appSize.width = deviceSize.width / appScale;
			appSize.height = deviceSize.height / appScale;
			appLeftOffset = Math.round((appSize.width - guiSize.width) / 2);
			appTopOffset = Math.round((appSize.height - guiSize.height) / 2);
			// scale the entire interface
			this.scaleX=this.scaleY=appScale;
			// centere horizontally/vertically
			this.x = (appLeftOffset*appScale);
			this.y = (appTopOffset*appScale);
			
			// store/public device bounds
			Global.device.left=-appLeftOffset;
			Global.device.right=guiSize.right+appLeftOffset;
			Global.device.top=-appTopOffset;
			Global.device.bottom=guiSize.bottom+appTopOffset;	
			
			// propagar resize (a elementos fijos)
			var contentAreaRect:Rectangle=Global.device.clone();
			
			// fondo
			fondo.x=Global.device.left;
			fondo.y=Global.device.top;
			fondo.width=Global.device.width;
			fondo.height=Global.device.height;
			/*
			// topbar
			if (topBar!=null && topBar.visible) {
				topBar.resize(Global.device);
				contentAreaRect.top+=topBar.height;
			}
			// buttonBar
			if (buttonBar!=null && buttonBar.visible) {
				buttonBar.resize(Global.device);
				contentAreaRect.bottom-=buttonBar.height;
			}
			
			// banner
			if (banner!=null && banner.visible) {
				banner.resize(new Rectangle(Global.device.x,buttonBar.y-buttonBar.height,Global.device.width,Global.device.height));
				contentAreaRect.bottom-=banner.height;
			}
			//*/
			// contentArea
			if (contentArea!=null && contentArea.visible) {
				contentArea.resize(contentAreaRect);
			}
		}
		
		// -------------------------------------------------------------------------------------------------
		
		public var estado:Estado=null;
		public var lastEstado:Estado=null;
		
		public function setEstado(nuevo:Estado) {
			if (nuevo!=estado) {
				lastEstado=estado;
				estado=nuevo;
				// mostrar boton atras
				//if (topBar!=null && nuevo!=Estado.INICIO && lastEstado!=Estado.INICIO)
				//	topBar.mostrarAtras();
			}
		}
		public function gotoEstado(nuevo:Estado, auxdata:Number=NaN) {
			if (nuevo==null) return;
			// salir del estado antiguo
			switch (estado) {
				case Estado.INICIO:
					InicioSalir();
					break;
				case Estado.SESION:
					SesionSalir();
					break;
				case Estado.AMIGOS:
					AmigosSalir();
					break;
				/*
				case Estado.LUGARES:
				case Estado.LUGARES_DETALLE:
					LugaresSalir();
					break;
				case Estado.EVENTOS:
					EventosSalir();
					break;
				case Estado.PROMOS:
				case Estado.PROMOS_DETALLE:
					PromosSalir();
					break;
				case Estado.CUENTA:
				case Estado.CUENTA_SOLICITUDES:
				case Estado.CUENTA_PREFERENCIAS:
					CuentaSalir();
					break;
				case Estado.BUSCAR:
					BuscarSalir();
					break;
				//*/
				default:break;
			}
			trace("-- gotoEstado: "+nuevo.name);
			// cambiar de estado
			setEstado(nuevo);
			// entrar al estado nuevo
			switch (estado) {
				case Estado.INICIO:
					InicioEntrar();
					break;
				case Estado.SESION:
					SesionEntrar();
					break;
				case Estado.AMIGOS:
					AmigosEntrar();
					break;
				/*
				case Estado.LUGARES:
				case Estado.LUGARES_DETALLE:
					LugaresEntrar(auxdata);
					break;
				case Estado.EVENTOS:
					EventosEntrar(auxdata);
					break;
				case Estado.PROMOS:
				case Estado.PROMOS_DETALLE:
					PromosEntrar(auxdata);
					break;
				case Estado.CUENTA:
				case Estado.CUENTA_SOLICITUDES:
				case Estado.CUENTA_PREFERENCIAS:
					CuentaEntrar();
					break;
				case Estado.BUSCAR:
				case Estado.BUSCAR_AMIGOS:
				case Estado.BUSCAR_SUBAMIGOS:
				case Estado.BUSCAR_GENTE:
				case Estado.BUSCAR_LUGARES:
				case Estado.BUSCAR_PROMOS:
					BuscarEntrar(auxdata);
					break;
				//*/
				default:break;
			}
		}
		
		// --------------------------------------------------------------------------------------- INICIO
		
		private function InicioEntrar() {
			trace(":: Inicio Entrar");
			
			// detener posible autorefresh ya iniciado (tras cerrar sesion)
			//Global.autoRefreshStop();
			
			// CREAR INTERFAZ INICIAL
			/*
			if (topBar==null) topBar=new TopBar();
			this.addChild(topBar);
			//*/
			
			if (contentArea==null) contentArea=new Content();
			this.addChild(contentArea);
			
			/*
			if (buttonBar==null) buttonBar=new ButtonBar();
			this.addChild(buttonBar);
			buttonBar.visible=false;
			
			if (banner==null) banner=new Banner();
			this.addChild(banner);
			banner.visible=false;
			//*/
			
			// mostrar pantalla de inicio de sesion
			//contentArea.setContent(new Inicio());
			resize(null);
			
			// CARGAR DATOS DE SESION ANTERIOR (SESION INICIADA?)
			Global.usuario=null;	// ningun usuario activo (hasta comprobar el almacenado)
			var u:Usuario=Usuario.load();
			if (u!=null && !isNaN(u.id)) {
				trace("   continua sesion previa: "+u.id+"="+u.nick);
				Global.usuario=u;	// registrar como usuario activo (en Global)
				// sesion previa iniciada
				// saltar a "Landing Page" Amigos
				this.gotoEstado(Estado.AMIGOS);
			} else {
				trace("   sin sesion previa");
				// necesario abrir sesion (o crear nuevo usuario)
				this.gotoEstado(Estado.SESION);
			}
			
		}
		private function InicioSalir() {
			trace(":: Inicio Salir");
			// activar GPS para busquedas por distancia
			Global.gpsInit();
			//topBar.mostrarCompleta(true);
			//if (buttonBar!=null) buttonBar.visible=true;
			//Global.autoRefreshInit();
		}
		
		// --------------------------------------------------------------------------------------- SESION
		private function SesionEntrar() {
			trace(":: Sesion Entrar");
			var s:Sesion=new Sesion();
			contentArea.setContent(s);
			resize(null);
			s.show();	// refresca sus datos
		}
		private function SesionSalir() {
			trace(":: Sesion Salir");
		}
		
		
		// --------------------------------------------------------------------------------------- AMIGOS
		private function AmigosEntrar() {
			trace(":: Amigos Entrar");
			var a:Amigos=new Amigos();
			//banner.visible=false; // pantalla amigos SIN publicidad
			//if (buttonBar!=null) buttonBar.visible=true; // asegurar barra de botones inferior
			contentArea.setContent(a);
			//buttonBar.activarBoton(this.estado);
			resize(null);
			a.show();
		}
		private function AmigosSalir() {
			trace(":: Amigos Salir");
		}
		
		
		// -------------------------------------------------------------------------------------------------
		
		public function refresh() {
			// recarga el contenido actual
			// con lo mismo con lo que se esté
			trace("REFRESH");
			switch(this.estado) {
				case Estado.INICIO:
					
					break;
				/*
				case Estado.AMIGOS:
				case Estado.AMIGOS_DETALLE:
					if (Global.amigos!=null) Global.amigos.refresh();
					break;
				case Estado.LUGARES:
				case Estado.LUGARES_DETALLE:
					if (Global.lugares!=null) Global.lugares.refresh();
					break;
				case Estado.EVENTOS:
					if (Global.eventos!=null) Global.eventos.refresh();
					break;
				case Estado.PROMOS:
				case Estado.PROMOS_DETALLE:
					if (Global.promos!=null) Global.promos.refresh();
					break;
				case Estado.CUENTA:
				case Estado.CUENTA_SOLICITUDES:
				case Estado.CUENTA_PREFERENCIAS:
					if (Global.cuenta!=null) Global.cuenta.refresh();
					break;
				case Estado.BUSCAR:
				case Estado.BUSCAR_AMIGOS:
				case Estado.BUSCAR_GENTE:
				case Estado.BUSCAR_LUGARES:
				case Estado.BUSCAR_PROMOS:
					if (Global.buscar!=null) Global.buscar.refresh();
					break;
				//*/
				default:
					break;
			}
			// comprobar nuevas solicitudes pendientes
			//this.topBar.refreshSolicitudes();
			
			// redibujar/redistribuir
			this.resize(null);
		}
		
		
		// handle Android BACK button
		protected function keyDown(event:KeyboardEvent):void {
			if( event.keyCode == Keyboard.BACK )
			{
				event.preventDefault();
				event.stopImmediatePropagation();
				// si no tenemos un mensaje en modal (picker)(espera)(alerta)
				if (!Global.modal) {
					//handle the button press here. 
					//if (this.topBar!=null) this.topBar.atrasClick();
				}
			}
		}
		
		// -------------------------------------------------------------------------------------------------
		
	}
	
}
