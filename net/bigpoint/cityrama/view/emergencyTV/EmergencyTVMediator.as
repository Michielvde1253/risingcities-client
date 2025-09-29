package net.bigpoint.cityrama.view.emergencyTV
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.emergencyTV.vo.EmergencyTVVo;
   import net.bigpoint.cityrama.model.emergencyTV.vo.TVShowVo;
   import net.bigpoint.cityrama.model.sound.SoundProxy;
   import net.bigpoint.cityrama.view.emergencyTV.components.EmergencyTV;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class EmergencyTVMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "EmergencyTVMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "EmergencyTVMediator";
      }
      
      private var _sP:SoundProxy;
      
      private var affectedBid:Number;
      
      private var _soundProxy:SoundProxy;
      
      private var _localStorageProxy:LocalStorageProxy;
      
      public function EmergencyTVMediator(param1:String, param2:Object)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            super(param1,param2);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.MINIMIZE_EMERGENCY_TV];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr120);
         }
         §§push(0);
         if(_loc3_ && _loc3_)
         {
         }
         addr120:
         if(ApplicationNotificationConstants.MINIMIZE_EMERGENCY_TV !== _loc2_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               §§push(this.component);
               if(!_loc3_)
               {
                  §§pop().dropButton.selected = true;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     §§push(this.component);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        addr74:
                        §§push(§§pop().tv);
                        if(!(_loc3_ && _loc3_))
                        {
                           §§pop().includeInLayout = this.component.tv.visible = false;
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(this.component);
                           }
                           break;
                        }
                        §§pop().stopClips();
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                        break;
                     }
                  }
                  break;
               }
               §§goto(addr74);
               §§push(§§pop().tv);
         }
      }
      
      public function get component() : EmergencyTV
      {
         return super.viewComponent as EmergencyTV;
      }
      
      public function setTVData(param1:EmergencyTVVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            if(param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§push(this.component);
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     §§push(true);
                     if(_loc4_)
                     {
                        §§pop().visible = §§pop();
                        if(!_loc3_)
                        {
                           §§push(this.component);
                           if(_loc4_)
                           {
                              §§pop().reset();
                              if(_loc4_)
                              {
                                 §§push(this.component);
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§pop().tvData = param1;
                                    if(_loc4_)
                                    {
                                    }
                                 }
                              }
                           }
                        }
                        addr79:
                        this.affectedBid = param1.affectedBuildingId;
                        var _loc2_:* = param1.showData.state;
                        if(_loc4_)
                        {
                           §§push(TVShowVo.FAIL);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(_loc2_);
                              if(_loc4_ || Boolean(this))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc4_ || Boolean(_loc2_))
                                    {
                                       §§push(0);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    else
                                    {
                                       addr226:
                                       §§push(1);
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(TVShowVo.SUCCESS);
                                    if(!_loc3_)
                                    {
                                       §§push(_loc2_);
                                       if(_loc3_)
                                       {
                                       }
                                       addr233:
                                       if(§§pop() !== §§pop())
                                       {
                                          §§push(3);
                                       }
                                    }
                                 }
                                 addr247:
                                 switch(§§pop())
                                 {
                                    case 0:
                                       §§push(this._soundProxy);
                                       if(_loc4_)
                                       {
                                          §§pop().playEmergencyFail();
                                          if(_loc4_ || _loc3_)
                                          {
                                             §§push(this._soundProxy);
                                             if(!(_loc3_ && Boolean(param1)))
                                             {
                                                §§pop().playMumble();
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   break;
                                                }
                                                addr135:
                                                §§push(this._soundProxy);
                                                if(!(_loc3_ && Boolean(param1)))
                                                {
                                                   §§pop().playMumble();
                                                   if(_loc4_)
                                                   {
                                                      break;
                                                   }
                                                   addr161:
                                                   §§push(this._soundProxy);
                                                }
                                                §§pop().playMumble();
                                                if(_loc3_ && Boolean(this))
                                                {
                                                }
                                                break;
                                             }
                                             addr171:
                                          }
                                          break;
                                       }
                                       addr158:
                                       §§pop().playTVTicker();
                                       if(_loc4_)
                                       {
                                          §§goto(addr161);
                                       }
                                       §§goto(addr171);
                                    case 1:
                                       §§push(this._soundProxy);
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§pop().playEmergencySuccess();
                                          if(!_loc3_)
                                          {
                                             §§goto(addr135);
                                          }
                                          §§goto(addr171);
                                       }
                                       §§goto(addr135);
                                    case 2:
                                       §§push(this._soundProxy);
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§goto(addr158);
                                       }
                                       §§goto(addr135);
                                 }
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(_loc4_)
                                 {
                                    §§goto(addr226);
                                 }
                                 §§goto(addr247);
                              }
                              else
                              {
                                 §§push(TVShowVo.START);
                              }
                           }
                           §§goto(addr233);
                           §§push(_loc2_);
                        }
                        §§push(2);
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                        §§goto(addr247);
                        addr83:
                     }
                     addr71:
                     §§pop().tvCollapsedState = §§pop();
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§goto(addr79);
                     }
                     §§goto(addr83);
                  }
                  addr67:
                  §§goto(addr71);
                  §§push(this._localStorageProxy.userdata.tvCollapsed);
               }
            }
            return;
         }
         §§goto(addr67);
         §§push(this.component);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.component.tv.removeEventListener(MouseEvent.CLICK,this.onTvClick);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._soundProxy = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
            if(_loc2_)
            {
               this._localStorageProxy = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
               if(_loc2_)
               {
               }
               addr74:
               this.component.addEventListener(EmergencyTV.EVENT_TOGGLE_TV,this.onTvToggle);
               addr72:
            }
            §§goto(addr79);
         }
         §§push(this.component);
         if(_loc2_ || Boolean(this))
         {
            §§pop().tv.addEventListener(MouseEvent.CLICK,this.onTvClick);
            if(!(_loc1_ && Boolean(this)))
            {
               §§goto(addr72);
            }
            addr79:
            return;
         }
         §§goto(addr74);
      }
      
      private function onTvToggle(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._localStorageProxy.userdata.tvCollapsed = this.component.tvCollapsedState;
            if(_loc2_)
            {
            }
            §§goto(addr39);
         }
         this._soundProxy.playTVSwitch();
         addr39:
      }
      
      private function onTvClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            sendNotification(ApplicationNotificationConstants.FIELD_PANTO_EMERGENCY,this.affectedBid);
         }
      }
      
      private function get soundProxy() : SoundProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._sP);
            if(_loc2_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     this._sP = facade.retrieveProxy(SoundProxy.NAME) as SoundProxy;
                  }
               }
            }
            §§goto(addr63);
         }
         addr63:
         this._sP;
         return §§pop();
      }
      
      public function hide() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.component.visible = false;
         }
      }
   }
}

