package net.bigpoint.cityrama.model.server.vo.server
{
   public class ConfigNewsscreenListDTO
   {
      private var _configNewsscreenSlideList:Vector.<ConfigNewsscreenSlideDTO>;
      
      public function ConfigNewsscreenListDTO(param1:Object)
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:Object = null;
         if(_loc6_ || _loc3_)
         {
            super();
            if(_loc6_)
            {
               this._configNewsscreenSlideList = new Vector.<ConfigNewsscreenSlideDTO>();
               if(_loc6_)
               {
               }
            }
            for each(_loc2_ in param1.s)
            {
               if(!_loc5_)
               {
                  this._configNewsscreenSlideList.push(new ConfigNewsscreenSlideDTO(_loc2_));
               }
            }
            addr77:
            return;
            addr45:
         }
         if(param1)
         {
            §§goto(addr45);
         }
         §§goto(addr77);
      }
      
      public function get slideList() : Vector.<ConfigNewsscreenSlideDTO>
      {
         return this._configNewsscreenSlideList;
      }
   }
}

