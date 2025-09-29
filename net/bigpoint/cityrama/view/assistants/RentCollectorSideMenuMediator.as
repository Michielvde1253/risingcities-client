package net.bigpoint.cityrama.view.assistants
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.model.assistants.AssistViewProxy;
   import net.bigpoint.cityrama.model.assistants.vo.RentCollectorSideMenuVo;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorInfoComponent;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorSideMenu;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.quest.WelcomeScreenMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RentCollectorSideMenuMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "RentCollectorSideMenuMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || RentCollectorSideMenuMediator)
      {
         NAME = "RentCollectorSideMenuMediator";
      }
      
      private var _assiViewProxy:AssistViewProxy;
      
      private var _playfieldObjProxy:PlayfieldObjectsProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _rentCollectorInfo:RentCollectorInfoComponent;
      
      private var _showTimer:Timer;
      
      private var _data:RentCollectorSideMenuVo;
      
      private var _soundProxy:SoundProxy;
      
      public function RentCollectorSideMenuMediator(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super(NAME,param1);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.onRegister();
            if(_loc1_ || Boolean(this))
            {
               this._assiViewProxy = facade.retrieveProxy(AssistViewProxy.NAME) as AssistViewProxy;
               if(!_loc2_)
               {
                  this._playfieldObjProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
                  if(_loc1_)
                  {
                  }
               }
               §§goto(addr97);
            }
            §§goto(addr78);
         }
         this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         if(!_loc2_)
         {
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            if(!_loc2_)
            {
               addr78:
               this._data = this._assiViewProxy.rentCollectorSideMenuVo;
               if(!(_loc2_ && _loc2_))
               {
                  addr90:
                  this.component.data = this._data;
                  if(!_loc2_)
                  {
                     §§goto(addr97);
                  }
               }
               §§goto(addr97);
            }
            addr97:
            this.setupListener();
            return;
         }
         §§goto(addr90);
      }
      
      private function setupListener() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.component);
            if(!(_loc1_ && _loc2_))
            {
               §§push(RentCollectorSideMenu.USE_COLLECTOR);
               if(!_loc1_)
               {
                  §§pop().addEventListener(§§pop(),this.onUseCollector);
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(this.component);
                     if(_loc2_)
                     {
                        §§push(RentCollectorSideMenu.HIDE_INFO);
                        if(_loc2_)
                        {
                           §§pop().addEventListener(§§pop(),this.onMouseOut);
                           if(_loc2_ || _loc2_)
                           {
                           }
                           §§goto(addr119);
                        }
                     }
                  }
                  addr82:
                  §§push(this.component);
                  if(_loc2_ || _loc2_)
                  {
                     addr98:
                     §§push(RentCollectorSideMenu.SHOW_HIRE_INFO);
                     if(_loc2_)
                     {
                        addr102:
                        §§pop().addEventListener(§§pop(),this.onMouseOver);
                        if(_loc2_ || _loc2_)
                        {
                           §§push(this.component);
                        }
                        §§goto(addr119);
                     }
                  }
                  §§push(RentCollectorSideMenu.PLUS_CLICKED);
               }
               §§pop().addEventListener(§§pop(),this.onPlusClick);
               §§goto(addr119);
            }
            addr68:
            §§push(RentCollectorSideMenu.SHOW_INFO);
            if(_loc2_ || Boolean(this))
            {
               §§pop().addEventListener(§§pop(),this.onMouseOver);
               if(_loc2_)
               {
                  §§goto(addr82);
               }
               addr119:
               return;
            }
            §§goto(addr102);
         }
         §§push(this.component);
         if(_loc2_)
         {
            §§goto(addr68);
         }
         §§goto(addr98);
      }
      
      private function onUseCollector(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopPropagation();
            if(_loc2_ || _loc2_)
            {
               §§push(this.component);
               if(_loc2_ || Boolean(this))
               {
                  §§pop().menuContainer.removeAllElements();
                  if(_loc2_)
                  {
                  }
                  addr71:
                  addr73:
                  if(this.residentialHarvestable)
                  {
                     if(!_loc3_)
                     {
                        sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_PLAYFIELD_USE_HARVESTHELPER_RESIDENTIAL);
                        if(!(_loc3_ && _loc3_))
                        {
                           this._soundProxy.playRentCollectorActivate();
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                     else
                     {
                        addr106:
                        this._data.currentState = RentCollectorInfoComponent.IDLE_INFO;
                        addr104:
                        if(_loc2_ || _loc3_)
                        {
                           addr123:
                           this._rentCollectorInfo.data = this._data;
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                  }
                  else
                  {
                     this._rentCollectorInfo = new RentCollectorInfoComponent();
                     if(!_loc3_)
                     {
                        §§goto(addr104);
                     }
                  }
                  §§goto(addr141);
               }
               §§goto(addr137);
            }
            §§push(this._data);
            if(!_loc3_)
            {
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(this._data);
                     if(!_loc3_)
                     {
                        §§push(§§pop().rentCollectorRunning);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           if(§§pop())
                           {
                              if(_loc2_ || _loc3_)
                              {
                                 §§goto(addr71);
                              }
                              §§goto(addr123);
                           }
                        }
                        §§goto(addr73);
                     }
                  }
               }
               §§goto(addr71);
            }
            §§goto(addr106);
         }
         addr137:
         §§pop().menuContainer.addElement(this._rentCollectorInfo);
         addr141:
         this.component;
      }
      
      private function onPlusClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            param1.stopPropagation();
            if(_loc2_ || _loc2_)
            {
               this.component.menuContainer.removeAllElements();
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr51);
            }
         }
         sendNotification(ApplicationNotificationConstants.OPEN_RENTCOLLECTOR_LAYER);
         addr51:
      }
      
      private function onMouseOut(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            param1.stopPropagation();
            if(_loc2_)
            {
            }
            §§goto(addr48);
         }
         if(this._data.currentState != RentCollectorInfoComponent.SUCCESS)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               this.component.menuContainer.removeAllElements();
            }
         }
         addr48:
      }
      
      private function onMouseOver(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            param1.stopPropagation();
            if(_loc2_ || Boolean(param1))
            {
               §§push(this.component);
               if(_loc2_)
               {
                  §§pop().menuContainer.removeAllElements();
                  if(!_loc3_)
                  {
                     if(param1.type == RentCollectorSideMenu.SHOW_INFO)
                     {
                        if(_loc2_)
                        {
                           §§push(this._data);
                           if(_loc2_ || _loc2_)
                           {
                              §§push(RentCollectorInfoComponent.RUNNING_INFO);
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§pop().currentState = §§pop();
                                 if(_loc2_ || Boolean(this))
                                 {
                                 }
                                 addr136:
                                 this._rentCollectorInfo.data = this._data;
                                 if(_loc3_ && _loc3_)
                                 {
                                 }
                              }
                              else
                              {
                                 addr91:
                                 §§pop().currentState = §§pop();
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                        }
                        else
                        {
                           addr85:
                           §§push(this._data);
                           if(_loc2_)
                           {
                              §§goto(addr91);
                              §§push(RentCollectorInfoComponent.HIRE_INFO);
                           }
                        }
                        addr109:
                        §§push(§§pop().timerVo);
                        if(_loc2_ || Boolean(param1))
                        {
                           if(§§pop())
                           {
                              if(_loc2_)
                              {
                                 addr120:
                                 §§push(this._data.timerVo);
                              }
                           }
                           §§goto(addr136);
                        }
                        §§pop().currentTime = this._timerProxy.currentTimeStamp;
                        if(!_loc3_)
                        {
                           §§goto(addr136);
                        }
                     }
                     else if(param1.type == RentCollectorSideMenu.SHOW_HIRE_INFO)
                     {
                        if(_loc2_)
                        {
                           §§goto(addr85);
                        }
                     }
                     this._rentCollectorInfo = new RentCollectorInfoComponent();
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr120);
                  }
                  §§push(this.component);
               }
               §§pop().menuContainer.addElement(this._rentCollectorInfo);
            }
            §§push(this._data);
            if(!_loc3_)
            {
               §§goto(addr109);
            }
            §§goto(addr120);
         }
      }
      
      private function get residentialHarvestable() : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:ResidentialFieldObject = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._playfieldObjProxy.residentialList;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc5_)
               {
                  continue;
               }
               §§push(_loc1_.residentialFieldObjectVo);
               if(!(_loc5_ && Boolean(_loc1_)))
               {
                  if(!§§pop().isHarvestReady)
                  {
                     continue;
                  }
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§push(_loc1_.residentialFieldObjectVo);
                     if(_loc4_)
                     {
                     }
                     addr79:
                     if(!§§pop().interactionBlockedByEmergency())
                     {
                        if(_loc4_)
                        {
                           break;
                        }
                     }
                     continue;
                  }
                  addr77:
                  §§goto(addr79);
                  §§push(_loc1_.residentialFieldObjectVo);
               }
               if(!§§pop().isConnectedToStreet)
               {
                  continue;
               }
               if(!(_loc4_ || Boolean(_loc1_)))
               {
                  continue;
               }
               §§goto(addr77);
            }
            return false;
         }
         return true;
      }
      
      override public function getMediatorName() : String
      {
         return NAME;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.ASSIST_DATA_CHANGE,ApplicationNotificationConstants.SHOW_RENTCOLLECTOR_SUCCESS,ApplicationNotificationConstants.TIMESTAMP_SET,ApplicationNotificationConstants.SHOW_GUI];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:Object = null;
         var _loc3_:* = param1.getName();
         if(!_loc5_)
         {
            §§push(ApplicationNotificationConstants.SHOW_GUI);
            if(_loc4_ || Boolean(param1))
            {
               §§push(_loc3_);
               if(_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc5_)
                     {
                        §§push(0);
                        if(!_loc4_)
                        {
                           addr306:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.TIMESTAMP_SET);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        §§push(_loc3_);
                        if(_loc4_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 §§push(1);
                                 if(_loc5_ && Boolean(param1))
                                 {
                                 }
                              }
                           }
                           else
                           {
                              §§push(ApplicationNotificationConstants.ASSIST_DATA_CHANGE);
                              if(_loc4_ || Boolean(_loc2_))
                              {
                              }
                           }
                        }
                        addr288:
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_ || Boolean(param1))
                           {
                           }
                        }
                        else
                        {
                           §§push(ApplicationNotificationConstants.SHOW_RENTCOLLECTOR_SUCCESS);
                        }
                        §§push(3);
                        if(_loc5_)
                        {
                        }
                     }
                     §§push(_loc3_);
                     if(_loc4_)
                     {
                        §§goto(addr288);
                     }
                  }
                  §§goto(addr319);
               }
               §§goto(addr310);
            }
            addr310:
            if(§§pop() === §§pop())
            {
               §§goto(addr288);
            }
            else
            {
               §§push(4);
            }
            addr319:
            switch(§§pop())
            {
               case 0:
                  if(facade.hasMediator(WelcomeScreenMediator.NAME))
                  {
                     if(!_loc5_)
                     {
                        return;
                     }
                  }
                  else
                  {
                     §§push(this.component);
                     if(!_loc4_)
                     {
                        addr62:
                        §§pop().data = this._data;
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                        break;
                     }
                     §§pop().visible = this.component.includeInLayout = param1.getBody();
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  break;
               case 1:
               case 2:
                  this._data = this._assiViewProxy.rentCollectorSideMenuVo;
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(this.component);
                     if(!_loc5_)
                     {
                        §§goto(addr62);
                     }
                  }
                  else
                  {
                     addr79:
                     §§push(this.component);
                  }
                  §§pop().menuContainer.removeAllElements();
                  if(!(_loc5_ && Boolean(this)))
                  {
                     _loc2_ = param1.getBody() as Object;
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§push(this._data);
                        if(_loc4_)
                        {
                           §§pop().currentState = RentCollectorInfoComponent.SUCCESS;
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              §§push(this._data);
                              if(_loc5_)
                              {
                              }
                              addr147:
                              §§pop().collectedEP = _loc2_.ep;
                              if(_loc5_)
                              {
                              }
                              addr190:
                              this._showTimer = new Timer(4000);
                              if(!(_loc5_ && Boolean(param1)))
                              {
                                 addr202:
                                 this._showTimer.addEventListener(TimerEvent.TIMER,this.onTimerFinished);
                                 if(_loc4_ || Boolean(param1))
                                 {
                                    addr216:
                                    this._showTimer.start();
                                 }
                              }
                              break;
                           }
                           this._rentCollectorInfo = new RentCollectorInfoComponent();
                           if(!(_loc5_ && Boolean(this)))
                           {
                              addr170:
                              this._rentCollectorInfo.data = this._data;
                              if(_loc4_ || Boolean(_loc3_))
                              {
                                 this.component.menuContainer.addElement(this._rentCollectorInfo);
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr202);
                              }
                              §§goto(addr216);
                           }
                           §§goto(addr190);
                        }
                        §§pop().collectedVC = _loc2_.vc;
                        if(!_loc5_)
                        {
                           §§push(this._data);
                           if(_loc4_ || Boolean(this))
                           {
                              §§pop().collectedPP = _loc2_.pp;
                              if(_loc4_ || Boolean(_loc2_))
                              {
                              }
                              §§goto(addr202);
                           }
                           §§goto(addr147);
                        }
                        §§goto(addr170);
                     }
                     §§goto(addr147);
                     §§push(this._data);
                  }
                  break;
               case 3:
                  if(param1.getBody())
                  {
                     if(_loc4_)
                     {
                        §§goto(addr79);
                     }
                     break;
                  }
                  §§goto(addr147);
            }
            return;
            §§push(_loc3_);
         }
         §§push(2);
         if(!_loc5_)
         {
            §§goto(addr306);
         }
         §§goto(addr319);
      }
      
      private function onTimerFinished(param1:TimerEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this._showTimer)
            {
               if(_loc3_)
               {
                  this._showTimer.stop();
                  if(!(_loc2_ && _loc3_))
                  {
                     this._showTimer.removeEventListener(TimerEvent.TIMER,this.onTimerFinished);
                     if(!(_loc2_ && _loc2_))
                     {
                        this._showTimer = null;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr86:
                  this._data.currentState = "";
                  addr84:
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr99);
               }
               §§goto(addr95);
            }
         }
         §§push(this._data);
         if(_loc3_ || _loc2_)
         {
            if(§§pop().currentState == RentCollectorInfoComponent.SUCCESS)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr84);
               }
               addr95:
               this.component.menuContainer.removeAllElements();
               addr99:
               return;
            }
            §§goto(addr84);
         }
         §§goto(addr86);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRemove();
            if(_loc1_)
            {
               §§push(this.component);
               if(!_loc2_)
               {
                  §§push(RentCollectorSideMenu.USE_COLLECTOR);
                  if(_loc1_ || Boolean(this))
                  {
                     §§pop().removeEventListener(§§pop(),this.onUseCollector);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(this.component);
                        if(_loc1_)
                        {
                           §§push(RentCollectorSideMenu.HIDE_INFO);
                           if(_loc1_)
                           {
                              §§pop().removeEventListener(§§pop(),this.onMouseOut);
                              if(!_loc2_)
                              {
                                 §§push(this.component);
                                 if(_loc1_)
                                 {
                                 }
                              }
                           }
                        }
                        addr119:
                        §§pop().removeEventListener(RentCollectorSideMenu.PLUS_CLICKED,this.onPlusClick);
                     }
                  }
                  addr105:
                  §§pop().removeEventListener(§§pop(),this.onMouseOver);
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
               §§push(RentCollectorSideMenu.SHOW_INFO);
               if(_loc1_ || _loc1_)
               {
                  §§pop().removeEventListener(§§pop(),this.onMouseOver);
                  if(_loc1_ || _loc1_)
                  {
                     §§push(this.component);
                     if(!_loc2_)
                     {
                        §§push(RentCollectorSideMenu.SHOW_HIRE_INFO);
                        if(_loc2_ && _loc1_)
                        {
                        }
                     }
                     §§goto(addr119);
                  }
               }
               §§goto(addr105);
            }
            §§goto(addr119);
            §§push(this.component);
         }
      }
      
      public function get component() : RentCollectorSideMenu
      {
         return super.viewComponent as RentCollectorSideMenu;
      }
      
      public function get rentCollectorSparkleSprite() : Sprite
      {
         return this.component.rentCollectorSparkleSprite;
      }
   }
}

