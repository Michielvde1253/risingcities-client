package net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ServerAssistTypeConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigAssistDTO;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.util.LocaUtils;
   
   public class AssistantUiInfolayerContentVo extends AbstractUIInfolayerContentVo
   {
      private var _data:ConfigAssistDTO;
      
      public function AssistantUiInfolayerContentVo(param1:uint, param2:Point, param3:ConfigAssistDTO)
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param2))
         {
            this._data = param3;
            if(!(_loc4_ && Boolean(this)))
            {
               super(param1,param2,"");
            }
         }
      }
      
      override public function get headerString() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._data);
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr68);
            }
            §§push(§§pop().type);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop() == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         §§push(LocaUtils.getString("rcl.misc.rentCollector","rcl.misc.rentCollector.name.capital"));
         if(_loc1_)
         {
            return §§pop();
         }
         addr68:
         if(§§pop())
         {
            if(_loc1_ || _loc2_)
            {
               §§push(this._data);
            }
         }
         return super.headerString;
      }
      
      public function get runtimeVo() : TimerBarComponentVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponentVo = null;
         if(!_loc2_)
         {
            if(!this._data)
            {
            }
            §§goto(addr61);
         }
         _loc1_ = new TimerBarComponentVo();
         if(_loc3_)
         {
            _loc1_.cycleLength = this._data.lifetime;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.waitingForStart = true;
         if(!_loc2_)
         {
            return _loc1_;
         }
         addr61:
         return null;
      }
      
      public function get infoText() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._data);
            if(!_loc2_)
            {
               §§goto(addr61);
            }
            §§push(§§pop().type);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop() == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL)
               {
                  if(_loc1_)
                  {
                  }
               }
               addr61:
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     §§push(this._data);
                  }
               }
               return "";
            }
            §§goto(addr60);
         }
         addr60:
         LocaUtils.getString("rcl.guiinfolayer.rentCollector","rcl.guiinfolayer.rentCollector.flavour");
         return §§pop();
      }
   }
}

