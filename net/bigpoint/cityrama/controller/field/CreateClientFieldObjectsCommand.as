package net.bigpoint.cityrama.controller.field
{
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerFeatureConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.vo.BridgeFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.PlayfieldSwitchFieldObjectVo;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CreateClientFieldObjectsCommand extends SimpleCommand
   {
      private var playfieldProxy:PlayfieldProxy;
      
      private var questProxy:QuestProxy;
      
      private var featureProxy:FeatureProxy;
      
      public function CreateClientFieldObjectsCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            this.playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
            if(_loc3_ || Boolean(this))
            {
               this.questProxy = facade.retrieveProxy(QuestProxy.NAME) as QuestProxy;
               if(_loc4_)
               {
               }
            }
            this.featureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
         }
         var _loc2_:* = this.playfieldProxy.config.id;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§push(HorizionSettingsVo.CITY_PLAYFIELD_ID);
            if(_loc3_ || Boolean(_loc2_))
            {
               §§push(_loc2_);
               if(_loc3_ || _loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_)
                     {
                        addr184:
                        §§push(2);
                        if(!_loc3_)
                        {
                           addr195:
                        }
                     }
                  }
                  else
                  {
                     §§push(HorizionSettingsVo.COASTAL_PLAYFIELD_ID);
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ || Boolean(param1))
                              {
                                 §§push(1);
                                 if(!(_loc4_ && Boolean(param1)))
                                 {
                                    addr161:
                                 }
                              }
                           }
                           else
                           {
                              §§push(HorizionSettingsVo.SUBURBAN_PLAYFIELD_ID);
                              if(_loc4_ && _loc3_)
                              {
                              }
                           }
                           addr192:
                           §§push(3);
                           if(!_loc4_)
                           {
                              §§goto(addr195);
                           }
                        }
                        addr191:
                        if(§§pop() === §§pop())
                        {
                           §§goto(addr192);
                        }
                        else
                        {
                           §§push(4);
                        }
                     }
                     §§push(_loc2_);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr191);
                  }
                  §§goto(addr200);
               }
               if(§§pop() === §§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr184);
                  }
                  §§goto(addr200);
               }
               else
               {
                  §§push(HorizionSettingsVo.MOUNTAIN_PLAYFIELD_ID);
               }
               §§goto(addr192);
            }
            §§goto(addr191);
            §§push(_loc2_);
         }
         §§push(0);
         if(!(_loc3_ || _loc3_))
         {
            §§goto(addr161);
         }
         addr200:
         switch(§§pop())
         {
            case 0:
               this.addBuildingsForCity();
               if(_loc3_)
               {
                  break;
               }
               addr70:
               break;
            case 1:
               this.addBuildingsForCoastal();
               if(_loc4_ && Boolean(_loc2_))
               {
                  addr76:
                  break;
               }
               §§goto(addr70);
               break;
            case 2:
               this.addBuildingsForSuburban();
               if(_loc3_)
               {
                  §§goto(addr76);
               }
               break;
            case 3:
               this.addBuildingsForMountain();
               if(_loc3_)
               {
                  break;
               }
         }
      }
      
      private function addBuildingsForCity() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:BridgeFieldObjectVo = new BridgeFieldObjectVo();
         if(!_loc4_)
         {
            _loc1_.currentPlayfieldId = HorizionSettingsVo.CITY_PLAYFIELD_ID;
            if(_loc5_ || Boolean(this))
            {
               _loc1_.targetPlayfieldId = HorizionSettingsVo.COASTAL_PLAYFIELD_ID;
               if(_loc5_)
               {
                  _loc1_.matrixCoordinates = new Rectangle(26,44,1,1);
                  if(_loc5_ || _loc3_)
                  {
                  }
               }
               addr70:
               sendNotification(ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM,_loc1_);
            }
            _loc1_.questIdentifier = "1960";
            if(!_loc4_)
            {
               _loc1_.enabledFeatureType = ServerFeatureConstants.COASTAL_PLAYFIELD_SWITCH;
               if(_loc5_)
               {
                  _loc1_.state = ConfigFactory.setPlayfieldSwitchFieldObjectVoState(_loc1_);
                  if(_loc5_)
                  {
                  }
               }
            }
            §§goto(addr70);
         }
         var _loc2_:PlayfieldSwitchFieldObjectVo = new PlayfieldSwitchFieldObjectVo();
         if(!(_loc4_ && Boolean(this)))
         {
            _loc2_.currentPlayfieldId = HorizionSettingsVo.CITY_PLAYFIELD_ID;
            if(_loc5_)
            {
               _loc2_.targetPlayfieldId = HorizionSettingsVo.SUBURBAN_PLAYFIELD_ID;
               if(_loc5_ || _loc3_)
               {
                  _loc2_.matrixCoordinates = new Rectangle(58,23,1,1);
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     _loc2_.questIdentifier = "2121";
                     if(_loc5_ || _loc3_)
                     {
                     }
                     addr141:
                     _loc2_.state = ConfigFactory.setPlayfieldSwitchFieldObjectVoState(_loc2_);
                     if(_loc5_)
                     {
                     }
                  }
                  _loc2_.enabledFeatureType = ServerFeatureConstants.SUBURBAN_PLAYFIELD_SWITCH;
                  if(!_loc4_)
                  {
                     §§goto(addr141);
                  }
               }
            }
            sendNotification(ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM,_loc2_);
         }
         var _loc3_:PlayfieldSwitchFieldObjectVo = new PlayfieldSwitchFieldObjectVo();
         if(_loc5_)
         {
            _loc3_.currentPlayfieldId = HorizionSettingsVo.CITY_PLAYFIELD_ID;
            if(!_loc4_)
            {
               _loc3_.targetPlayfieldId = HorizionSettingsVo.MOUNTAIN_PLAYFIELD_ID;
               if(_loc5_ || Boolean(_loc1_))
               {
                  _loc3_.matrixCoordinates = new Rectangle(28,2,1,1);
                  if(!_loc4_)
                  {
                     _loc3_.questIdentifier = "2128";
                     if(_loc5_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            _loc3_.enabledFeatureType = ServerFeatureConstants.MOUNTAIN_PLAYFIELD_SWITCH;
            if(_loc5_)
            {
               _loc3_.state = ConfigFactory.setPlayfieldSwitchFieldObjectVoState(_loc3_);
               if(_loc4_ && Boolean(_loc1_))
               {
               }
            }
            sendNotification(ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM,_loc3_);
         }
      }
      
      private function addBuildingsForCoastal() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BridgeFieldObjectVo = new BridgeFieldObjectVo();
         if(!_loc2_)
         {
            _loc1_.currentPlayfieldId = HorizionSettingsVo.COASTAL_PLAYFIELD_ID;
            if(!_loc2_)
            {
               _loc1_.targetPlayfieldId = HorizionSettingsVo.CITY_PLAYFIELD_ID;
               if(_loc3_)
               {
                  _loc1_.matrixCoordinates = new Rectangle(4,1,1,1);
                  if(_loc3_)
                  {
                     _loc1_.state = ConfigFactory.setPlayfieldSwitchFieldObjectVoState(_loc1_);
                     if(!_loc2_)
                     {
                        sendNotification(ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM,_loc1_);
                     }
                  }
               }
            }
         }
      }
      
      private function addBuildingsForSuburban() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PlayfieldSwitchFieldObjectVo = new PlayfieldSwitchFieldObjectVo();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.currentPlayfieldId = HorizionSettingsVo.SUBURBAN_PLAYFIELD_ID;
            if(_loc3_)
            {
            }
            addr68:
            sendNotification(ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM,_loc1_);
            §§goto(addr73);
         }
         _loc1_.targetPlayfieldId = HorizionSettingsVo.CITY_PLAYFIELD_ID;
         if(!_loc2_)
         {
            _loc1_.matrixCoordinates = new Rectangle(0,18,1,1);
            if(_loc3_)
            {
               _loc1_.state = ConfigFactory.setPlayfieldSwitchFieldObjectVoState(_loc1_);
               if(_loc3_)
               {
               }
               addr73:
               return;
            }
         }
         §§goto(addr68);
      }
      
      private function addBuildingsForMountain() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PlayfieldSwitchFieldObjectVo = new PlayfieldSwitchFieldObjectVo();
         if(!_loc2_)
         {
            _loc1_.currentPlayfieldId = HorizionSettingsVo.MOUNTAIN_PLAYFIELD_ID;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.targetPlayfieldId = HorizionSettingsVo.CITY_PLAYFIELD_ID;
               if(!_loc2_)
               {
                  _loc1_.matrixCoordinates = new Rectangle(36,31,1,1);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.state = ConfigFactory.setPlayfieldSwitchFieldObjectVoState(_loc1_);
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         sendNotification(ApplicationNotificationConstants.PLAYFIELD_ADD_ITEM,_loc1_);
         addr78:
      }
   }
}

