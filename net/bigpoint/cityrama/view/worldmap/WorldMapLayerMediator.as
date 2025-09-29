package net.bigpoint.cityrama.view.worldmap
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerFeatureConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.CityProxy;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.server.vo.server.PlayfieldLightVo;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import net.bigpoint.event.SimpleEvent;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class WorldMapLayerMediator extends Mediator implements IDataReceiverMediator
   {
      public static const NAME:String = "WorldMapLayerMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && WorldMapLayerMediator))
      {
         NAME = "WorldMapLayerMediator";
      }
      
      private var _showCloseButton:Boolean;
      
      public function WorldMapLayerMediator(param1:String, param2:*)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            super(param1,param2);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(param1 is Boolean)
            {
               if(_loc2_ || _loc2_)
               {
                  this._showCloseButton = param1 as Boolean;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr61);
         }
         this.collectPlayfieldData();
         if(!_loc3_)
         {
            this.component.setData(this._showCloseButton);
         }
         addr61:
      }
      
      private function collectPlayfieldData() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:FeatureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         var _loc2_:Array = [true,_loc1_.isFeatureEnabled(ServerFeatureConstants.COASTAL_PLAYFIELD_SWITCH),_loc1_.isFeatureEnabled(ServerFeatureConstants.SUBURBAN_PLAYFIELD_SWITCH),_loc1_.isFeatureEnabled(ServerFeatureConstants.MOUNTAIN_PLAYFIELD_SWITCH)];
         if(_loc3_)
         {
            this.component.setValidPlayfields(_loc2_);
         }
      }
      
      public function get component() : WorldMapLayer
      {
         return viewComponent as WorldMapLayer;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.addListeners();
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.removeListeners();
            if(_loc2_)
            {
            }
            §§goto(addr29);
         }
         facade.sendNotification(ApplicationNotificationConstants.SHOW_GUI,true);
         addr29:
      }
      
      private function addListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(_loc2_)
            {
               §§pop().addEventListener(Event.CLOSE,this.finalCall);
               if(_loc2_ || Boolean(this))
               {
                  §§push(this.component);
               }
            }
            §§pop().addEventListener(WorldMapLayer.EVENT_PLAYFIELD_SELECTED,this.onPlayfieldSelected);
         }
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(!(_loc1_ && _loc2_))
            {
               §§pop().removeEventListener(Event.CLOSE,this.finalCall);
               if(_loc1_)
               {
               }
               §§goto(addr46);
            }
            §§goto(addr41);
         }
         addr41:
         §§pop().removeEventListener(WorldMapLayer.EVENT_PLAYFIELD_SELECTED,this.onPlayfieldSelected);
         addr46:
         this.component;
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
      
      private function onPlayfieldSelected(param1:SimpleEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:int = param1.data as int;
         var _loc3_:PlayfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§push(Boolean(_loc3_));
            if(_loc5_ || Boolean(_loc2_))
            {
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§pop();
                     if(!_loc4_)
                     {
                        §§push(_loc3_.config);
                        if(_loc5_)
                        {
                           §§push(§§pop());
                           if(_loc5_ || Boolean(_loc3_))
                           {
                           }
                           addr153:
                           if(§§pop())
                           {
                              if(_loc5_ || Boolean(this))
                              {
                                 addr161:
                                 facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_SWITCH_PLAYFIELD,_loc2_);
                              }
                           }
                        }
                        addr85:
                        if(§§pop().id == _loc2_)
                        {
                           if(!(_loc4_ && Boolean(this)))
                           {
                              this.finalCall();
                              if(!(_loc4_ && Boolean(_loc3_)))
                              {
                                 return;
                              }
                           }
                        }
                        §§push(this.isValidPlayfield(_loc2_));
                        if(!(_loc5_ || Boolean(_loc2_)))
                        {
                           §§goto(addr153);
                        }
                     }
                     addr130:
                     facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_SWITCH_PLAYFIELD,_loc2_);
                     if(!(_loc5_ || Boolean(this)))
                     {
                        §§goto(addr161);
                     }
                     else
                     {
                        addr149:
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     §§goto(addr85);
                     §§push(_loc3_.config);
                  }
                  §§goto(addr85);
               }
               else
               {
                  §§push(this.isValidPlayfield(_loc2_));
               }
               §§goto(addr153);
            }
            if(§§pop())
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr130);
               }
            }
            §§goto(addr149);
         }
      }
      
      private function isValidPlayfield(param1:int) : Boolean
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:PlayfieldLightVo = null;
         var _loc2_:CityProxy = facade.retrieveProxy(CityProxy.NAME) as CityProxy;
         for each(_loc3_ in _loc2_.city.playfields)
         {
            if(_loc6_)
            {
               if(_loc3_.configId == param1)
               {
                  if(_loc6_)
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
   }
}

