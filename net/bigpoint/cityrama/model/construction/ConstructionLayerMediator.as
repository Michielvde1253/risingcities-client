package net.bigpoint.cityrama.model.construction
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.constructionLayer.ConstructionLayer;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.TownHallFieldObject;
   import net.bigpoint.cityrama.view.interfaces.IDataReceiverMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ConstructionLayerMediator extends Mediator implements IDataReceiverMediator
   {
      public static const START_STEP_NORMAL:String = "START_STEP_NORMAL";
      
      public static const INSTANT_FINISH_STEP:String = "INSTANT_FINISH_STEP";
      
      public static const INSTANT_FINISH_ALL:String = "INSTANT_FINISH_ALL";
      
      public static const NAME:String = "ConstructionlayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || ConstructionLayerMediator)
      {
         START_STEP_NORMAL = "START_STEP_NORMAL";
         if(_loc2_)
         {
            INSTANT_FINISH_STEP = "INSTANT_FINISH_STEP";
            if(_loc2_)
            {
               INSTANT_FINISH_ALL = "INSTANT_FINISH_ALL";
               if(_loc2_ || ConstructionLayerMediator)
               {
               }
            }
         }
         NAME = "ConstructionlayerMediator";
      }
      
      private var _data:ConstructionLayerVo;
      
      private var _waitingForUpdate:Boolean;
      
      private var _soundProxy:SoundProxy;
      
      public function ConstructionLayerMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.BUILDING_CONSTRUCTION_STATE_CHANGED,ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED,ApplicationNotificationConstants.REALCURRENCY_CHANGED,ApplicationNotificationConstants.INGAMECURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(!_loc4_)
         {
            §§push(ApplicationNotificationConstants.BUILDING_CONSTRUCTION_STATE_CHANGED);
            if(_loc3_ || Boolean(param1))
            {
               §§push(_loc2_);
               if(!_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(0);
                        if(!(_loc3_ || _loc3_))
                        {
                           addr97:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.INVENTORY_GOODS_CHANGED);
                     if(_loc3_)
                     {
                        §§push(_loc2_);
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        addr110:
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_ && Boolean(_loc2_))
                           {
                           }
                        }
                        else
                        {
                           addr136:
                           if(ApplicationNotificationConstants.INGAMECURRENCY_CHANGED !== _loc2_)
                           {
                              §§push(4);
                           }
                        }
                        §§push(3);
                        if(!_loc4_)
                        {
                           addr141:
                        }
                     }
                  }
                  §§goto(addr146);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc3_)
                  {
                     §§push(1);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§goto(addr97);
                     }
                     else
                     {
                        §§goto(addr141);
                     }
                  }
               }
               else
               {
                  §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr136);
               }
               §§goto(addr146);
            }
            §§push(_loc2_);
            if(_loc3_)
            {
               §§goto(addr110);
            }
            §§goto(addr136);
         }
         §§push(2);
         if(_loc3_ || Boolean(this))
         {
         }
         addr146:
         switch(§§pop())
         {
            case 0:
               this.updateData();
               if(_loc3_)
               {
               }
               break;
            case 1:
            case 2:
            case 3:
               this.updateResources();
               if(_loc3_ || Boolean(param1))
               {
                  break;
               }
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(param1 is ConstructionLayerVo)
            {
               if(_loc3_ || _loc3_)
               {
                  this._data = param1 as ConstructionLayerVo;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr51);
         }
         this.component.data = this._data;
         addr51:
      }
      
      private function updateData() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ConstructionLayerDataProxy = null;
         if(!_loc2_)
         {
            if(!this._data)
            {
            }
            §§goto(addr66);
         }
         _loc1_ = facade.retrieveProxy(ConstructionLayerDataProxy.NAME) as ConstructionLayerDataProxy;
         if(_loc3_ || _loc3_)
         {
            this.setData(_loc1_.CreateConstructionLayerVo(this._data.billboardObject,this._data.isUpgrade));
            if(_loc3_)
            {
            }
            §§goto(addr66);
         }
         this._waitingForUpdate = false;
         addr66:
      }
      
      private function updateResources() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ConstructionLayerDataProxy = null;
         if(_loc2_ || _loc3_)
         {
            if(this._waitingForUpdate)
            {
            }
            §§goto(addr69);
         }
         _loc1_ = facade.retrieveProxy(ConstructionLayerDataProxy.NAME) as ConstructionLayerDataProxy;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.UpdateConstructionLayerVoResources(this._data);
            if(_loc2_ || Boolean(this))
            {
               this.component.updateData();
            }
         }
         addr69:
      }
      
      private function get component() : ConstructionLayer
      {
         return this.viewComponent as ConstructionLayer;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRegister();
            if(!_loc2_)
            {
               this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
               if(_loc1_)
               {
                  §§push(this.component);
                  if(!(_loc2_ && _loc2_))
                  {
                     addr97:
                     §§push(START_STEP_NORMAL);
                     if(_loc1_ || _loc1_)
                     {
                        §§pop().addEventListener(§§pop(),this.startStepNormal);
                        if(_loc2_)
                        {
                        }
                        addr107:
                        §§push(this.component);
                     }
                     §§pop().addEventListener(§§pop(),this.instantFinishAll);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr107);
                     }
                     §§goto(addr120);
                  }
                  §§goto(addr109);
               }
               §§goto(addr85);
            }
            §§push(this.component);
            if(_loc1_ || _loc2_)
            {
               §§push(INSTANT_FINISH_STEP);
               if(_loc1_ || _loc2_)
               {
                  §§pop().addEventListener(§§pop(),this.instantFinishStep);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr85:
                     §§push(this.component);
                     if(!_loc2_)
                     {
                        addr89:
                        §§goto(addr97);
                        §§push(INSTANT_FINISH_ALL);
                     }
                     addr109:
                     §§pop().addEventListener(Event.CLOSE,this.finalCall);
                     if(_loc1_)
                     {
                     }
                     addr120:
                     return;
                  }
               }
               §§goto(addr97);
            }
            §§goto(addr89);
         }
         facade.sendNotification(VirtualTaskNotificationInterest.MINILAYER_CONSTRUCTION_OPENED);
         §§goto(addr97);
      }
      
      private function startStepNormal(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.stopImmediatePropagation();
            §§goto(addr195);
         }
         §§push(this._data);
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(§§pop().isUpgrade);
            if(!(_loc3_ && _loc2_))
            {
               §§push(!§§pop());
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(§§pop());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(!§§pop())
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     addr137:
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           addr140:
                           sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_CONSTRUCTIONPHASE_PROCESS,{
                              "boost":false,
                              "vo":this._data.billboardObject.billboardObjectVo
                           });
                           if(_loc2_ || Boolean(param1))
                           {
                              §§goto(addr159);
                           }
                        }
                        addr195:
                        if(_loc2_)
                        {
                           param1.stopPropagation();
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(this._soundProxy);
                              if(_loc2_)
                              {
                                 §§pop().playButtonClick();
                                 if(_loc3_ && Boolean(this))
                                 {
                                 }
                              }
                              addr184:
                              §§pop().playConstruction();
                              if(_loc2_ || _loc3_)
                              {
                                 addr192:
                                 this._waitingForUpdate = true;
                              }
                           }
                           addr182:
                           §§goto(addr184);
                           §§push(this._soundProxy);
                           addr159:
                        }
                        return;
                     }
                     sendNotification(ApplicationNotificationConstants.UPGRADE_BILLBOARD_BUILDING,this._data.billboardObject.billboardObjectVo);
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr182);
                     }
                     §§goto(addr192);
                  }
                  addr112:
                  if(§§pop())
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr137);
               }
               §§pop();
               if(!(_loc3_ && _loc2_))
               {
                  §§push(this._data);
               }
               §§goto(addr140);
            }
            §§pop();
            if(_loc2_ || _loc2_)
            {
               §§push(this._data);
               if(_loc2_)
               {
                  §§push(§§pop().constructionSteps.length > 0);
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr112);
                     §§push(§§pop());
                  }
                  §§goto(addr137);
               }
            }
            §§goto(addr192);
         }
         §§goto(addr137);
         §§push(§§pop().constructionSteps[0].state == ConstructionLayerStepVo.STATE_DONE);
      }
      
      private function instantFinishStep(param1:Event) : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:ConstructionLayerStepVo = null;
         var _loc4_:TimerProxy = null;
         var _loc5_:int = 0;
         var _loc6_:PlayerResourceProxy = null;
         var _loc2_:* = -1;
         var _loc7_:int = 0;
         var _loc8_:* = this._data.constructionSteps;
         while(true)
         {
            for each(_loc3_ in _loc8_)
            {
               if(_loc10_ || Boolean(this))
               {
                  §§push(_loc3_.state);
                  if(_loc10_ || Boolean(_loc3_))
                  {
                     addr86:
                     §§push(ConstructionLayerStepVo.STATE_RUNNING);
                     if(!_loc9_)
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc10_ || Boolean(param1))
                        {
                           if(!§§pop())
                           {
                              if(_loc9_ && Boolean(this))
                              {
                              }
                           }
                           addr87:
                           if(!§§pop())
                           {
                              continue;
                           }
                        }
                        §§pop();
                        if(_loc10_)
                        {
                           §§push(_loc3_.state);
                        }
                     }
                     §§goto(addr87);
                     §§push(§§pop() == §§pop());
                  }
                  §§goto(addr86);
                  §§push(ConstructionLayerStepVo.STATE_AVAILABLE);
               }
               _loc4_ = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
               if(_loc10_ || Boolean(param1))
               {
                  _loc3_.currentTime = _loc4_.currentTimeStamp;
                  if(_loc10_ || Boolean(_loc3_))
                  {
                  }
                  addr118:
                  _loc6_ = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                  §§push(_loc6_.realCurrency);
                  if(_loc10_)
                  {
                     if(§§pop() < _loc5_)
                     {
                        if(_loc10_ || Boolean(this))
                        {
                           facade.sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              return;
                           }
                           break;
                        }
                     }
                     else
                     {
                        §§push(_loc3_.state);
                        if(_loc10_)
                        {
                           §§push(ConstructionLayerStepVo.STATE_RUNNING);
                           if(_loc10_ || Boolean(param1))
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(!(_loc9_ && Boolean(_loc2_)))
                                 {
                                    §§push(_loc3_.phaseID);
                                    if(_loc10_ || Boolean(param1))
                                    {
                                    }
                                    addr193:
                                    _loc2_ = §§pop();
                                    if(_loc9_ && Boolean(_loc3_))
                                    {
                                       continue;
                                    }
                                    this._waitingForUpdate = true;
                                    if(_loc10_ || Boolean(_loc3_))
                                    {
                                       facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_BOOSTPHASE,{
                                          "buildingId":this._data.billboardObject.billboardObjectVo.buildingDTO.id,
                                          "phaseId":_loc2_,
                                          "boost":true
                                       });
                                       if(_loc10_ || Boolean(_loc3_))
                                       {
                                          return;
                                       }
                                       continue;
                                    }
                                 }
                                 break;
                              }
                              §§push(_loc3_.state);
                           }
                           addr246:
                           if(§§pop() == §§pop())
                           {
                              if(!_loc10_)
                              {
                                 continue;
                              }
                           }
                           break;
                        }
                        §§goto(addr246);
                        §§push(ConstructionLayerStepVo.STATE_AVAILABLE);
                     }
                     this._waitingForUpdate = true;
                     if(!_loc9_)
                     {
                        facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_BUILDING_CONSTRUCTIONPHASE_PROCESS,{
                           "boost":true,
                           "vo":this._data.billboardObject.billboardObjectVo
                        });
                        if(!(_loc9_ && Boolean(this)))
                        {
                           break;
                        }
                     }
                     continue;
                  }
                  §§goto(addr193);
                  §§push(§§pop());
               }
               _loc5_ = _loc3_.instantFinishCost;
               §§goto(addr118);
            }
            return;
         }
      }
      
      private function instantFinishAll(param1:Event) : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc3_:ConstructionLayerStepVo = null;
         var _loc6_:ConfigPhaseDTO = null;
         var _loc2_:* = -1;
         var _loc4_:* = 0;
         var _loc5_:TimerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         var _loc8_:int = 0;
         var _loc9_:* = this._data.constructionSteps;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc9_,_loc8_));
            if(!_loc10_)
            {
               if(!§§pop())
               {
                  if(!(_loc10_ && Boolean(_loc3_)))
                  {
                     if(_loc11_)
                     {
                        _loc8_ = 0;
                     }
                     _loc9_ = this._data.billboardObject.billboardObjectVo.configPlayfieldItemVo.constructionPhases;
                     while(true)
                     {
                        §§push(§§hasnext(_loc9_,_loc8_));
                        break loop0;
                     }
                  }
                  addr222:
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     if(!_loc10_)
                     {
                        §§push(_loc2_ == -1);
                        if(!_loc10_)
                        {
                           §§push(§§pop());
                           if(!(_loc10_ && Boolean(_loc2_)))
                           {
                              if(§§pop())
                              {
                                 if(!(_loc10_ && Boolean(_loc2_)))
                                 {
                                    §§pop();
                                    if(!(_loc10_ && Boolean(param1)))
                                    {
                                       §§push(this._data);
                                       if(!(_loc10_ && Boolean(_loc3_)))
                                       {
                                          §§push(§§pop().isUpgrade);
                                          if(_loc11_)
                                          {
                                          }
                                       }
                                       addr301:
                                       addr298:
                                       if(§§pop().billboardObject is TownHallFieldObject)
                                       {
                                       }
                                       addr347:
                                       var _loc7_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                                       §§push(_loc7_.realCurrency);
                                       if(_loc11_ || Boolean(_loc2_))
                                       {
                                          §§push(_loc4_);
                                          if(!_loc10_)
                                          {
                                             if(§§pop() < §§pop())
                                             {
                                                if(_loc11_ || Boolean(this))
                                                {
                                                   facade.sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
                                                   if(_loc11_ || Boolean(this))
                                                   {
                                                      return;
                                                   }
                                                }
                                                §§goto(addr567);
                                             }
                                             §§push(_loc4_ > 0);
                                             if(_loc11_ || Boolean(this))
                                             {
                                                §§push(§§pop());
                                                if(!(_loc10_ && Boolean(_loc2_)))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc10_)
                                                      {
                                                      }
                                                      addr463:
                                                      §§push(!§§pop());
                                                      if(!(_loc10_ && Boolean(this)))
                                                      {
                                                         addr471:
                                                         §§push(§§pop());
                                                         if(_loc11_)
                                                         {
                                                         }
                                                         §§goto(addr501);
                                                      }
                                                      §§pop();
                                                      if(!_loc10_)
                                                      {
                                                         §§push(this._data);
                                                         if(_loc11_ || Boolean(this))
                                                         {
                                                            addr489:
                                                            §§push(§§pop().constructionSteps.length > 0);
                                                            if(!(_loc10_ && Boolean(_loc2_)))
                                                            {
                                                               addr500:
                                                               addr501:
                                                               if(§§pop())
                                                               {
                                                                  if(!(_loc10_ && Boolean(_loc3_)))
                                                                  {
                                                                     addr509:
                                                                     §§pop();
                                                                     §§goto(addr565);
                                                                  }
                                                               }
                                                               if(§§pop())
                                                               {
                                                                  if(!_loc10_)
                                                                  {
                                                                     facade.sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_REQUEST_INSTANTFINISH,{
                                                                        "buildingId":this._data.billboardObject.billboardObjectVo.buildingDTO.id,
                                                                        "configId":_loc2_
                                                                     });
                                                                     addr529:
                                                                     if(!_loc10_)
                                                                     {
                                                                        addr552:
                                                                     }
                                                                  }
                                                                  §§goto(addr565);
                                                               }
                                                               else
                                                               {
                                                                  sendNotification(ApplicationNotificationConstants.INSTANT_UPGRADE_REQUEST,this._data.billboardObject.billboardObjectVo.buildingDTO.id);
                                                                  if(!_loc10_)
                                                                  {
                                                                     addr565:
                                                                     if(_loc11_ || Boolean(_loc2_))
                                                                     {
                                                                        addr519:
                                                                        §§push(this._data.constructionSteps[0].state == ConstructionLayerStepVo.STATE_DONE);
                                                                     }
                                                                     this.finalCall();
                                                                     §§goto(addr567);
                                                                  }
                                                               }
                                                               addr567:
                                                               return;
                                                               §§push(§§pop());
                                                            }
                                                            §§goto(addr509);
                                                         }
                                                         §§goto(addr519);
                                                      }
                                                      §§goto(addr529);
                                                   }
                                                   addr438:
                                                   if(§§pop())
                                                   {
                                                      if(_loc11_ || Boolean(param1))
                                                      {
                                                         §§push(this._data);
                                                         if(_loc11_ || Boolean(_loc2_))
                                                         {
                                                            §§push(§§pop().isUpgrade);
                                                            if(!(_loc10_ && Boolean(_loc3_)))
                                                            {
                                                               §§goto(addr463);
                                                            }
                                                            §§goto(addr471);
                                                         }
                                                         §§goto(addr489);
                                                      }
                                                      §§goto(addr552);
                                                   }
                                                   §§goto(addr509);
                                                }
                                                if(!§§pop())
                                                {
                                                   if(!_loc10_)
                                                   {
                                                      §§goto(addr463);
                                                   }
                                                   §§goto(addr500);
                                                }
                                                §§goto(addr471);
                                             }
                                             §§pop();
                                             if(_loc11_ || Boolean(param1))
                                             {
                                                §§push(_loc2_);
                                             }
                                             §§goto(addr519);
                                          }
                                          addr427:
                                          §§push(§§pop() == §§pop());
                                          if(!_loc10_)
                                          {
                                             §§push(!§§pop());
                                             if(_loc11_ || Boolean(_loc3_))
                                             {
                                                §§goto(addr438);
                                             }
                                             §§goto(addr500);
                                          }
                                          §§goto(addr509);
                                       }
                                       §§goto(addr427);
                                       §§push(-1);
                                    }
                                 }
                                 §§push(§§pop());
                                 if(_loc11_ || Boolean(this))
                                 {
                                 }
                              }
                              §§push(§§pop());
                           }
                           if(§§pop())
                           {
                              if(_loc10_)
                              {
                              }
                           }
                           §§goto(addr301);
                        }
                        §§pop();
                        if(!_loc10_)
                        {
                           §§goto(addr298);
                           §§push(this._data);
                        }
                     }
                     _loc8_ = 0;
                  }
                  for each(_loc6_ in this._data.billboardObject.billboardObjectVo.configPlayfieldItemVo.activePhases)
                  {
                     if(_loc6_.phaseType == ServerPhaseTypes.INSTANT_UPGRADE)
                     {
                        if(_loc11_ || Boolean(_loc3_))
                        {
                           §§push(_loc6_.phaseId);
                           if(_loc11_ || Boolean(this))
                           {
                              §§push(§§pop());
                           }
                           _loc2_ = §§pop();
                        }
                        break;
                     }
                  }
                  §§goto(addr347);
               }
               else
               {
                  _loc3_ = §§nextvalue(_loc8_,_loc9_);
                  if(!(_loc10_ && Boolean(_loc3_)))
                  {
                     §§push(_loc3_.state);
                     if(!(_loc10_ && Boolean(_loc2_)))
                     {
                        addr141:
                        §§push(ConstructionLayerStepVo.STATE_AVAILABLE);
                        if(_loc11_ || Boolean(_loc3_))
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc11_ || Boolean(_loc2_))
                           {
                              §§push(§§pop());
                              if(!_loc10_)
                              {
                                 if(!§§pop())
                                 {
                                    if(!(_loc10_ && Boolean(param1)))
                                    {
                                       §§pop();
                                       addr161:
                                       if(!_loc10_)
                                       {
                                          §§push(_loc3_.state);
                                          if(_loc11_ || Boolean(_loc3_))
                                          {
                                          }
                                          addr139:
                                          §§push(ConstructionLayerStepVo.STATE_UNAVAILABLE);
                                       }
                                       §§push(_loc4_);
                                       if(_loc11_ || Boolean(param1))
                                       {
                                          §§push(int(§§pop() + _loc3_.instantFinishCost));
                                       }
                                       _loc4_ = §§pop();
                                       continue;
                                    }
                                 }
                                 addr120:
                                 §§push(§§pop());
                              }
                              if(!§§pop())
                              {
                                 if(_loc10_ && Boolean(param1))
                                 {
                                 }
                              }
                              addr142:
                              if(!§§pop())
                              {
                                 continue;
                              }
                              if(_loc11_ || Boolean(param1))
                              {
                              }
                              §§goto(addr161);
                           }
                           §§pop();
                           if(!(_loc10_ && Boolean(this)))
                           {
                              §§goto(addr139);
                              §§push(_loc3_.state);
                           }
                        }
                        §§goto(addr142);
                        §§push(§§pop() == §§pop());
                     }
                     §§push(ConstructionLayerStepVo.STATE_RUNNING);
                     if(!(_loc10_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc11_ || Boolean(param1))
                        {
                           §§goto(addr120);
                        }
                        §§goto(addr142);
                     }
                     §§goto(addr141);
                  }
                  _loc3_.currentTime = _loc5_.currentTimeStamp;
                  if(!(_loc11_ || Boolean(_loc3_)))
                  {
                     continue;
                  }
                  §§goto(addr161);
               }
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc6_ = §§nextvalue(_loc8_,_loc9_);
               if(_loc6_.phaseType != ServerPhaseTypes.INSTANT_CONSTRUCTION)
               {
                  continue;
               }
               if(_loc11_)
               {
                  §§push(_loc6_.phaseId);
                  if(_loc11_)
                  {
                     §§push(§§pop());
                  }
                  _loc2_ = §§pop();
               }
            }
            §§goto(addr222);
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.onRemove();
            if(_loc2_)
            {
               §§push(this.component);
               if(_loc2_ || _loc1_)
               {
                  §§pop().removeEventListener(Event.CLOSE,this.finalCall);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(this.component);
                     if(_loc2_ || _loc2_)
                     {
                        §§push(START_STEP_NORMAL);
                        if(_loc2_ || Boolean(this))
                        {
                           §§pop().removeEventListener(§§pop(),this.startStepNormal);
                           if(_loc2_)
                           {
                              §§push(this.component);
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        addr89:
                        §§pop().removeEventListener(§§pop(),this.instantFinishStep);
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                     §§push(INSTANT_FINISH_STEP);
                     if(!(_loc1_ && _loc2_))
                     {
                        §§goto(addr89);
                     }
                     addr102:
                     §§pop().removeEventListener(§§pop(),this.instantFinishAll);
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr111);
               }
               addr101:
               §§goto(addr102);
               §§push(INSTANT_FINISH_ALL);
            }
            §§goto(addr101);
            §§push(this.component);
         }
         facade.sendNotification(VirtualTaskNotificationInterest.MINILAYER_CONSTRUCTION_CLOSED);
         addr111:
      }
      
      private function finalCall(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            facade.sendNotification(ApplicationNotificationConstants.POPUP_REMOVE,this.mediatorName);
         }
      }
   }
}

