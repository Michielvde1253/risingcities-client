package net.bigpoint.cityrama.controller.quest.infrastructure
{
   import as3isolib.geom.IsoMath;
   import as3isolib.geom.Pt;
   import com.greensock.TweenMax;
   import eDpLib.events.ProxyEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.EmergencyConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.dropIcons.vo.DropIconVO;
   import net.bigpoint.cityrama.model.emergencyTV.EmergencyTVProxy;
   import net.bigpoint.cityrama.model.emergencyTV.vo.TVShowVo;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestRewardInfoVo;
   import net.bigpoint.cityrama.view.emergencyTV.EmergencyTVMediator;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ActivatorFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.TownHallFieldObject;
   import net.bigpoint.field3d.interfaces.IObject3D;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class InfrastructureIntroductionQuestHandleTownhallBehaviorCommand extends SimpleCommand implements ICommand
   {
      private var _questProxy:QuestProxy;
      
      private var _playfieldObjectsProxy:PlayfieldObjectsProxy;
      
      private var _questId:Number;
      
      private var _done:Boolean;
      
      public function InfrastructureIntroductionQuestHandleTownhallBehaviorCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         if(_loc7_ || Boolean(param1))
         {
            this.prepareProxys();
         }
         var _loc2_:String = param1.getBody().localeId as String;
         if(!(_loc8_ && Boolean(_loc2_)))
         {
            this._questId = param1.getBody().questId as Number;
         }
         var _loc3_:ActivatorFieldObject = this._playfieldObjectsProxy.getCurrentActivatorFieldObject();
         if(!(_loc8_ && Boolean(_loc3_)))
         {
            if(_loc3_)
            {
               if(_loc8_)
               {
               }
            }
            §§goto(addr71);
         }
         if(!(_loc3_ is TownHallFieldObject))
         {
            if(_loc7_ || Boolean(_loc3_))
            {
               return;
            }
         }
         addr71:
         var _loc4_:TownHallFieldObject = this._playfieldObjectsProxy.getTownHall();
         if(_loc4_ == null)
         {
            if(!_loc8_)
            {
               TweenMax.delayedCall(1,facade.sendNotification,[param1.getName(),param1.getBody()]);
               if(_loc8_ && Boolean(param1))
               {
               }
            }
            return;
         }
         _loc4_.townHallFieldObjectVo.fakeAnimationForQuest = "";
         var _loc5_:EmergencyTVMediator = facade.retrieveMediator(EmergencyTVMediator.NAME) as EmergencyTVMediator;
         var _loc6_:* = _loc2_;
         if(!(_loc8_ && Boolean(_loc2_)))
         {
            §§push("471");
            if(!_loc8_)
            {
               §§push(_loc6_);
               if(_loc7_ || Boolean(this))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc7_)
                     {
                        addr311:
                        §§push(2);
                        if(_loc7_ || Boolean(this))
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push("473");
                     if(_loc8_ && Boolean(param1))
                     {
                     }
                     addr302:
                     §§push(_loc6_);
                  }
                  §§goto(addr324);
               }
               addr303:
               if(§§pop() === §§pop())
               {
                  §§goto(addr311);
               }
               else
               {
                  §§push(3);
               }
               §§goto(addr324);
            }
            §§push(_loc6_);
            if(_loc7_)
            {
               if(§§pop() === §§pop())
               {
                  if(_loc7_)
                  {
                     §§push(1);
                     if(_loc7_ || Boolean(this))
                     {
                     }
                  }
                  else
                  {
                     §§goto(addr311);
                  }
               }
               else
               {
                  §§goto(addr302);
                  §§push("474");
               }
               §§goto(addr324);
            }
            §§goto(addr303);
         }
         §§push(0);
         if(_loc7_)
         {
         }
         addr324:
         switch(§§pop())
         {
            case 0:
               §§push(_loc4_.townHallFieldObjectVo);
               if(_loc7_ || Boolean(_loc2_))
               {
                  §§push(EmergencyConstants.EMERGENCY_STATUS_STARTED);
                  if(_loc7_ || Boolean(_loc2_))
                  {
                     §§pop().fakeAnimationForQuest = §§pop();
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        _loc5_.setTVData(EmergencyTVProxy.getEmergencyTVVo(999,ServerTagConstants.FIRE_DEPARTMENT,999,TVShowVo.START,_loc4_.townHallFieldObjectVo.buildingDTO.id));
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           addr328:
                           §§push(_loc4_.townHallFieldObjectVo);
                           if(!_loc7_)
                           {
                              addr232:
                              §§push(EmergencyConstants.EMERGENCY_INPROGRESS);
                           }
                           _loc4_.invalidateAnimationSlotManager();
                           if(!_loc8_)
                           {
                              addr332:
                              _loc4_.invalidateIconStateManager();
                           }
                           break;
                        }
                        addr206:
                        §§goto(addr328);
                     }
                     addr245:
                     _loc4_.townHallFieldObjectVo.hideIconsForMoveMode = true;
                     addr242:
                     if(_loc7_)
                     {
                        addr248:
                        §§goto(addr328);
                     }
                     §§goto(addr332);
                  }
                  addr234:
                  §§pop().fakeAnimationForQuest = §§pop();
                  if(_loc7_ || Boolean(_loc2_))
                  {
                     §§goto(addr242);
                  }
                  §§goto(addr328);
               }
               §§push(true);
               if(_loc7_ || Boolean(_loc3_))
               {
                  §§pop().hideIconsForMoveMode = §§pop();
                  if(_loc7_)
                  {
                     §§goto(addr328);
                  }
                  else
                  {
                     addr202:
                     _loc5_.hide();
                     if(_loc7_)
                     {
                        §§goto(addr206);
                     }
                     else
                     {
                        §§goto(addr242);
                     }
                  }
                  §§goto(addr332);
               }
               §§goto(addr245);
            case 1:
               §§push(_loc4_.townHallFieldObjectVo);
               if(_loc7_)
               {
                  §§push(EmergencyConstants.EMERGENCY_STATUS_STARTED);
                  if(_loc7_)
                  {
                     §§pop().fakeAnimationForQuest = §§pop();
                     if(_loc7_)
                     {
                        §§goto(addr202);
                     }
                     §§goto(addr332);
                  }
                  §§goto(addr328);
               }
               else
               {
                  §§goto(addr232);
               }
            case 2:
               TweenMax.delayedCall(3,this.completeIt,[_loc4_]);
               if(_loc7_)
               {
                  sendNotification(ApplicationNotificationConstants.SPAWN_EMERGENCY_CITIZEN);
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     §§push(_loc4_.townHallFieldObjectVo);
                     if(!_loc8_)
                     {
                        §§goto(addr232);
                     }
                     §§goto(addr245);
                  }
                  §§goto(addr248);
               }
               §§goto(addr328);
            default:
               §§goto(addr328);
         }
      }
      
      private function completeIt(param1:TownHallFieldObject) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            param1.townHallFieldObjectVo.fakeAnimationForQuest = EmergencyConstants.EMERGENCY_STATUS_SUCCESS;
            if(!_loc2_)
            {
               param1.invalidateAnimationSlotManager();
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr50);
         }
         param1.addEventListener(MouseEvent.CLICK,this.onTownHallClick);
         addr50:
      }
      
      private function onTownHallClick(param1:ProxyEvent) : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc3_:DropIconVO = null;
         var _loc7_:QuestRewardInfoVo = null;
         if(_loc11_)
         {
            if(this._done)
            {
               if(!(_loc10_ && Boolean(this)))
               {
                  return;
               }
            }
         }
         this._done = true;
         var _loc2_:IObject3D = this._playfieldObjectsProxy.getTownHall();
         if(_loc11_ || Boolean(_loc2_))
         {
            §§push((_loc2_ as TownHallFieldObject).townHallFieldObjectVo);
            if(!(_loc10_ && Boolean(_loc3_)))
            {
               §§push(false);
               if(_loc11_ || Boolean(this))
               {
                  §§pop().hideIconsForMoveMode = §§pop();
                  §§goto(addr115);
               }
               §§pop().userInteractionLocked = §§pop();
               if(_loc11_ || Boolean(_loc3_))
               {
                  (_loc2_ as TownHallFieldObject).invalidateIconStateManager();
                  if(_loc11_)
                  {
                  }
                  §§goto(addr115);
               }
               (_loc2_ as TownHallFieldObject).invalidateAnimationSlotManager();
               §§goto(addr115);
            }
            §§pop().fakeAnimationForQuest = "";
            if(_loc10_ && Boolean(param1))
            {
            }
            addr115:
            if(_loc11_ || Boolean(this))
            {
               §§push((_loc2_ as TownHallFieldObject).townHallFieldObjectVo);
               if(_loc11_)
               {
               }
               addr96:
               §§push(false);
            }
            var _loc4_:* = 0;
            var _loc5_:Pt = IsoMath.isoToScreen(new Pt(_loc2_.x + _loc2_.width / 2,_loc2_.y + _loc2_.length / 2));
            var _loc6_:Point = new Point(_loc5_.x,_loc5_.y);
            for each(_loc7_ in this._questProxy.getQuestByID(this._questId).rewards)
            {
               §§push(_loc7_.type);
               if(_loc11_ || Boolean(this))
               {
                  §§push(ServerOutputConstants.GOOD);
                  if(!_loc10_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc10_ && Boolean(param1)))
                        {
                           _loc3_ = new DropIconVO(_loc7_.questRewardVo.goodConfig.gfxId.toString(),_loc6_);
                           if(!(_loc10_ && Boolean(_loc2_)))
                           {
                              TweenMax.delayedCall(_loc4_,facade.sendNotification,[ApplicationNotificationConstants.DROPICON_HANDLE_ISO_DROP,_loc3_]);
                              if(_loc11_)
                              {
                              }
                              addr233:
                              continue;
                           }
                           §§push(_loc4_);
                           if(!(_loc10_ && Boolean(_loc2_)))
                           {
                              §§push(§§pop() + 0.1);
                              if(_loc11_)
                              {
                                 §§push(§§pop());
                              }
                           }
                           _loc4_ = §§pop();
                           §§goto(addr233);
                        }
                     }
                     else
                     {
                        §§push(_loc7_.type);
                        if(!(_loc10_ && Boolean(_loc2_)))
                        {
                           §§push(ServerTagConstants.GOOD_KEY);
                           if(!_loc10_)
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(_loc11_)
                                 {
                                    _loc3_ = new DropIconVO(_loc7_.type,_loc6_);
                                    if(!(_loc10_ && Boolean(_loc3_)))
                                    {
                                       TweenMax.delayedCall(_loc4_,facade.sendNotification,[ApplicationNotificationConstants.DROPICON_HANDLE_ISO_DROP,_loc3_]);
                                       if(_loc11_ || Boolean(_loc2_))
                                       {
                                          §§push(_loc4_);
                                          if(!_loc10_)
                                          {
                                             §§push(§§pop() + 0.1);
                                             if(_loc11_)
                                             {
                                             }
                                             addr288:
                                             _loc4_ = §§pop();
                                          }
                                          §§goto(addr288);
                                          §§push(§§pop());
                                       }
                                    }
                                    continue;
                                 }
                              }
                              else
                              {
                                 §§push(_loc7_.type);
                              }
                           }
                        }
                     }
                     addr295:
                     _loc3_ = new DropIconVO(_loc7_.type,_loc6_);
                     if(_loc11_ || Boolean(this))
                     {
                        TweenMax.delayedCall(_loc4_,facade.sendNotification,[ApplicationNotificationConstants.DROPICON_HANDLE_ISO_DROP,_loc3_]);
                        if(_loc11_ || Boolean(this))
                        {
                           §§push(_loc4_);
                           if(!_loc10_)
                           {
                              §§push(§§pop() + 0.1);
                              if(_loc11_ || Boolean(param1))
                              {
                                 §§push(§§pop());
                              }
                           }
                           _loc4_ = §§pop();
                        }
                     }
                     continue;
                  }
                  addr294:
                  if(§§pop() != §§pop())
                  {
                     continue;
                  }
                  §§goto(addr295);
               }
               §§goto(addr294);
               §§push(ServerOutputConstants.RESOURCE);
            }
            return;
         }
         §§goto(addr96);
         §§push((_loc2_ as TownHallFieldObject).townHallFieldObjectVo);
      }
      
      private function prepareProxys() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._questProxy = facade.retrieveProxy(QuestProxy.NAME) as QuestProxy;
            if(!(_loc2_ && _loc1_))
            {
               this._playfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
            }
         }
      }
   }
}

