package  {
	
	public class Usuario {

		public var id:Number;
		public var nick:String;
		public var nombre:String;
		public var email:String;
		public var foto:String;
		public var telefono:String;
		public var gps_lon:Number;
		public var gps_lat:Number;

		public function Usuario(ob:Object=null) {
			reset();
		}
		
		private static function fromObject(ob:Object=null):Usuario {
			var r:Usuario=null;
			if (ob!=null) {
				r=new Usuario();
				r.update(ob);
			}
			return r;
		}
		public function update(ob:Object=null) {
			if (ob!=null) {
				if (ob.id!=undefined) this.id=ob.id;
				if (ob.nick!=undefined) this.nick=ob.nick;
				if (ob.nombre!=undefined) this.nombre=ob.nombre;
				if (ob.foto!=undefined) this.foto=ob.foto;
				if (ob.telefono!=undefined) this.telefono=ob.telefono;
				if (ob.email!=undefined) this.email=ob.email;
			}
		}
		
		private function reset() {
			id=NaN;
			nick=null;
			nombre=null;
			telefono=null;
			foto=null;
			email=null;
			gps_lon=NaN;
			gps_lat=NaN;
		}
		
		public static function load():Usuario {
			return Usuario.fromObject(Global.so.data.usuario);
		}
		
		public static function clear():Usuario {
			Global.push_unregister();
			Global.so.data.usuario=null;
			Global.so.flush();
			return null;
		}

		public function save():void {
			Global.so.data.usuario=this;
			Global.so.flush();
		}

		
	}
	
}
