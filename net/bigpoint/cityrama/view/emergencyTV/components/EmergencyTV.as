package net.bigpoint.cityrama.view.emergencyTV.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.containers.Canvas;
   import mx.core.IFlexModuleFactory;
   import mx.core.UIComponentDescriptor;
   import mx.core.mx_internal;
   import mx.effects.Move;
   import mx.effects.easing.Linear;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.as3toolbox.bitmapclip.BitmapClip;
   import net.bigpoint.cityrama.model.emergencyTV.vo.EmergencyTVVo;
   import net.bigpoint.cityrama.view.common.FilterUtils;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.cityrama.view.emergencyTV.skins.TVDropButtonSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.ToggleButton;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class EmergencyTV extends Group implements IBindingClient
   {
      private static const TICKER_SPEED:Number = 1200;
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && EmergencyTV))
      {
         TICKER_SPEED = 1200;
         if(_loc2_)
         {
         }
         §§goto(addr29);
      }
      
      public static const EVENT_TOGGLE_TV:String = "EVENT_TOGGLE_TV";
      
      addr29:
      
      private var _92895825alarm:BriskMCDynaLib;
      
      private var _432870145dropButton:ToggleButton;
      
      private var _1869907812maskCanvas:Canvas;
      
      private var _301100856move_ticker:Move;
      
      private var _278873964newsGroup:Group;
      
      private var _418658237newsTicker:LocaLabel;
      
      private var _3714tv:NewsComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _tvData:EmergencyTVVo;
      
      private var _dataDirty:Boolean;
      
      private var _siren:BitmapClip;
      
      private var _tickerDuration:Number = 1000;
      
      private var _intervalID:uint;
      
      private var _sirenLoaded:Boolean;
      
      private var _tvCollapsedState:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function EmergencyTV()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc4_ && _loc3_))
               {
                  addr173:
                  §§push(§§newactivation());
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(!_loc4_)
                  {
                     addr185:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return EmergencyTV[param1];
                     },bindings,watchers);
                     if(_loc4_)
                     {
                     }
                     addr235:
                     this.visible = false;
                     if(_loc3_)
                     {
                        this.includeInLayout = false;
                        if(!(_loc4_ && _loc2_))
                        {
                           this.mxmlContent = [this._EmergencyTV_VGroup1_c()];
                           if(!_loc4_)
                           {
                              addr257:
                              this._EmergencyTV_Move1_i();
                              if(_loc4_)
                              {
                              }
                           }
                        }
                     }
                     loop0:
                     while(true)
                     {
                        §§push(§§newactivation());
                        loop1:
                        while(true)
                        {
                           §§push(§§pop().§§slot[4]);
                           while(true)
                           {
                              §§push(§§newactivation());
                              while(true)
                              {
                                 if(§§pop() < §§pop().§§slot[1].length)
                                 {
                                    Binding(bindings[i]).execute();
                                    if(_loc4_ && _loc3_)
                                    {
                                       continue loop0;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc4_)
                                    {
                                       continue loop1;
                                    }
                                    §§push(§§pop().§§slot[4]);
                                    if(_loc4_)
                                    {
                                       break;
                                    }
                                    §§push(uint(§§pop() + 1));
                                    if(_loc4_ && _loc1_)
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc4_)
                                    {
                                       continue;
                                    }
                                    §§pop().§§slot[4] = §§pop();
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       continue loop0;
                                    }
                                 }
                                 return;
                              }
                           }
                        }
                     }
                  }
                  addr196:
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_)
                     {
                     }
                     §§goto(addr235);
                  }
               }
               this.addEventListener("creationComplete",this.___EmergencyTV_Group1_creationComplete);
               if(_loc3_ || Boolean(this))
               {
                  addr273:
                  §§push(§§newactivation());
               }
               §§goto(addr235);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && _loc2_))
            {
               this.mx_internal::_bindings = [];
               if(!(_loc4_ && _loc1_))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ || _loc1_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc4_ && _loc2_))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_)
                        {
                        }
                        §§goto(addr196);
                     }
                     addr138:
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           addr148:
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              addr151:
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_emergencyTV_components_EmergencyTVWatcherSetupUtil");
                              if(!(_loc4_ && _loc1_))
                              {
                                 addr170:
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                 }
                              }
                              §§goto(addr196);
                           }
                           §§goto(addr173);
                        }
                        §§goto(addr257);
                     }
                  }
               }
               §§goto(addr185);
            }
            super();
            if(_loc3_ || _loc3_)
            {
               mx_internal::_document = this;
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§pop().§§slot[1] = this._EmergencyTV_bindingsSetup();
                     if(!_loc4_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§pop().§§slot[2] = [];
                           if(!_loc4_)
                           {
                              §§push(§§newactivation());
                              if(_loc3_ || Boolean(this))
                              {
                                 §§pop().§§slot[3] = this;
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr170);
                              }
                           }
                           §§goto(addr148);
                        }
                        §§goto(addr151);
                     }
                     §§goto(addr273);
                  }
                  §§goto(addr173);
               }
               §§goto(addr257);
            }
            §§goto(addr138);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr185);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            EmergencyTV._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.commitProperties();
            §§goto(addr98);
         }
         this._siren.play();
         if(_loc3_ || _loc3_)
         {
            addr98:
            if(_loc3_ || Boolean(this))
            {
               §§push(this._dataDirty);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(this._tvData.active);
                        if(_loc2_ && _loc2_)
                        {
                        }
                        addr73:
                        if(§§pop())
                        {
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                     }
                     addr106:
                     this.complete();
                  }
                  §§goto(addr108);
               }
               if(!§§pop())
               {
                  if(_loc3_)
                  {
                     this.includeInLayout = this.visible = false;
                     if(_loc3_ || _loc3_)
                     {
                        return;
                     }
                  }
                  §§goto(addr108);
               }
               §§goto(addr73);
               §§push(this._sirenLoaded);
            }
            this.tv.newsData = this._tvData.showData;
            if(!_loc2_)
            {
               §§goto(addr106);
            }
            addr108:
            return;
         }
         §§goto(addr106);
      }
      
      private function dropButton_clickHandler(param1:MouseEvent = null) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            addr76:
            §§push(this.tv);
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(this.tv);
               if(_loc3_)
               {
                  §§push(§§pop().visible = !this.tv.includeInLayout);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§pop().includeInLayout = §§pop();
                     if(!_loc4_)
                     {
                        this._tvCollapsedState = !this.tv.includeInLayout;
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr93);
                  }
                  §§goto(addr80);
               }
               addr78:
               addr80:
               §§pop().stopClips(§§pop());
               if(!(_loc4_ && Boolean(this)))
               {
                  dispatchEvent(new Event(EVENT_TOGGLE_TV));
               }
               addr93:
               return;
               §§push(!§§pop().includeInLayout);
            }
            §§goto(addr78);
            §§push(this.tv);
         }
         §§goto(addr76);
         §§push(this.tv);
      }
      
      private function onCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.alarm.addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onAlarmLoaded);
         }
      }
      
      private function onAlarmLoaded(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._sirenLoaded = true;
            if(_loc3_)
            {
               this.alarm.removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onAlarmLoaded);
               if(_loc3_)
               {
               }
            }
            this._siren = new BitmapClip(this.alarm.movieClip,"tv_alarm",10);
            if(_loc3_ || Boolean(this))
            {
               this._siren.play();
            }
         }
         while(true)
         {
            §§push(this.alarm);
            if(_loc3_ || _loc2_)
            {
               if(§§pop().numChildren <= 0)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr102);
               }
               §§push(this.alarm);
               if(!_loc2_)
               {
                  §§pop().removeChildAt(0);
                  if(!(_loc2_ && _loc2_))
                  {
                     continue;
                  }
               }
               break;
               §§push(this.alarm);
            }
            break;
         }
         §§pop().addChild(this._siren);
         addr102:
      }
      
      private function complete() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            var _loc2_:Boolean;
            this.includeInLayout = _loc2_ = true;
            this.visible = _loc2_;
            if(_loc3_)
            {
               §§push(this.newsTicker);
               if(_loc3_ || _loc1_)
               {
                  §§pop().text = this._tvData.newsText;
                  if(_loc3_)
                  {
                     this.move_ticker.xFrom = this.maskCanvas.width;
                     if(_loc3_)
                     {
                     }
                  }
               }
               var _loc1_:Number = §§pop().measuredWidth + this.maskCanvas.width;
               addr56:
               if(_loc3_)
               {
                  this.move_ticker.xTo = -(_loc1_ - this.maskCanvas.width);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.move_ticker.repeatCount = 0;
                     if(_loc4_)
                     {
                     }
                     addr142:
                     this.startTimer();
                     §§goto(addr144);
                  }
                  addr105:
                  §§push(this);
                  §§push(_loc1_);
                  if(!_loc4_)
                  {
                     §§push(§§pop() / 100);
                     if(_loc4_)
                     {
                     }
                     addr122:
                     §§pop()._tickerDuration = §§pop();
                     if(_loc3_ || _loc2_)
                     {
                        this.move_ticker.duration = this._tickerDuration;
                        if(_loc3_)
                        {
                        }
                        addr144:
                        return;
                     }
                     this.move_ticker.play();
                     if(_loc4_)
                     {
                     }
                     §§goto(addr142);
                  }
                  §§goto(addr122);
                  §§push(§§pop() * TICKER_SPEED);
               }
               this.move_ticker.repeatDelay = 0;
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr105);
               }
               §§goto(addr142);
            }
            §§push(this.newsTicker);
            if(_loc3_)
            {
               §§pop().validateNow();
            }
         }
         §§goto(addr56);
         §§push(this.newsTicker);
      }
      
      private function tickerPause() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.move_ticker.pause();
         }
      }
      
      private function tickerResume() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.move_ticker.resume();
         }
      }
      
      private function startTimer() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            clearInterval(this._intervalID);
            if(!(_loc1_ && Boolean(this)))
            {
               this._intervalID = setInterval(this.reset,this._tvData.showTime);
            }
         }
      }
      
      public function reset() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            clearInterval(this._intervalID);
            if(!_loc3_)
            {
               var _loc1_:Boolean;
               this.visible = _loc1_ = false;
               this.includeInLayout = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr92);
            }
            §§goto(addr69);
         }
         §§push(this.tv);
         if(!(_loc3_ && Boolean(this)))
         {
            this.tv.visible = _loc1_ = true;
            §§pop().includeInLayout = _loc1_;
            if(_loc2_)
            {
               addr69:
               this.dropButton.selected = false;
               if(!(_loc3_ && _loc3_))
               {
                  this.move_ticker.stop();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr102);
               }
               §§goto(addr92);
            }
            addr92:
            this._siren.stop();
            if(_loc2_ || _loc1_)
            {
               addr104:
               this.tv.stopClips();
               addr102:
            }
            return;
         }
         §§goto(addr104);
      }
      
      public function set tvData(param1:EmergencyTVVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            if(!RandomUtilities.isEqual(param1,this._tvData))
            {
               if(!_loc3_)
               {
                  this._dataDirty = true;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr62:
                  invalidateProperties();
               }
            }
            §§goto(addr64);
         }
         this._tvData = param1;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr62);
         }
         addr64:
      }
      
      public function get tvCollapsedState() : Boolean
      {
         return this._tvCollapsedState;
      }
      
      public function set tvCollapsedState(param1:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || param1)
         {
            this._tvCollapsedState = param1;
            if(_loc4_ || param1)
            {
               this.dropButton.selected = param1;
               if(_loc4_ || _loc3_)
               {
               }
            }
            addr94:
            this.tv.stopClips(!this.tv.includeInLayout);
            addr95:
            return;
            addr88:
            addr92:
            addr90:
         }
         §§push(this.tv);
         if(_loc4_)
         {
            §§push(this.tv);
            if(!_loc3_)
            {
               §§push(param1);
               if(_loc4_)
               {
                  §§push(!§§pop());
               }
               §§push(§§pop().visible = §§pop());
               if(_loc4_ || param1)
               {
                  §§pop().includeInLayout = §§pop();
                  if(_loc4_ || Boolean(this))
                  {
                     §§goto(addr88);
                  }
                  §§goto(addr95);
               }
               §§goto(addr94);
            }
            §§goto(addr92);
         }
         §§goto(addr90);
      }
      
      private function _EmergencyTV_Move1_i() : Move
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Move = new Move();
         if(_loc3_)
         {
            this.move_ticker = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr38);
         }
         BindingManager.executeBindings(this,"move_ticker",this.move_ticker);
         addr38:
         return _loc1_;
      }
      
      private function _EmergencyTV_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr60);
         }
         _loc1_.mxmlContent = [this._EmergencyTV_BriskMCDynaLib1_i(),this._EmergencyTV_Group2_i(),this._EmergencyTV_NewsComponent1_i()];
         if(_loc3_)
         {
            addr60:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr70:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr70);
      }
      
      private function _EmergencyTV_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_emergency";
            if(_loc2_)
            {
               _loc1_.dynaMCSourceName = "emergency_alarm";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "alarm";
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr94);
            }
            addr88:
            BindingManager.executeBindings(this,"alarm",this.alarm);
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr94);
         }
         this.alarm = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr88);
         }
         addr94:
         return _loc1_;
      }
      
      private function _EmergencyTV_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._EmergencyTV_BriskImageDynaLib1_c(),this._EmergencyTV_HGroup1_c()];
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.id = "newsGroup";
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr94);
                  }
               }
            }
            §§goto(addr88);
         }
         this.newsGroup = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            addr88:
            BindingManager.executeBindings(this,"newsGroup",this.newsGroup);
            §§goto(addr94);
         }
         addr94:
         return _loc1_;
      }
      
      private function _EmergencyTV_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_emergency";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "news_frame_top";
               if(!_loc3_)
               {
                  _loc1_.left = 2;
                  if(_loc3_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyTV_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.height = 23;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.paddingLeft = 4;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.gap = 0;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr78);
                  }
               }
            }
            _loc1_.mxmlContent = [this._EmergencyTV_Group3_c(),this._EmergencyTV_ToggleButton1_i()];
            if(!_loc2_)
            {
               §§goto(addr78);
            }
         }
         _loc1_.document = this;
         addr78:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyTV_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._EmergencyTV_Canvas1_i()];
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _EmergencyTV_Canvas1_i() : Canvas
      {
         var temp:Canvas;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = new Canvas();
            if(_loc2_ || _loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
                  §§pop().§§slot[1].horizontalScrollPolicy = "off";
                  if(_loc2_ || _loc1_)
                  {
                     §§push(§§newactivation());
                     if(!(_loc3_ && _loc1_))
                     {
                        §§pop().§§slot[1].width = 220;
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc2_)
                           {
                           }
                           addr105:
                           §§pop().§§slot[1].id = "maskCanvas";
                           if(_loc2_)
                           {
                              §§push(§§newactivation());
                              if(_loc2_ || _loc1_)
                              {
                              }
                              addr134:
                              §§pop().§§slot[1].mx_internal::_documentDescriptor = new UIComponentDescriptor({
                                 "type":Canvas,
                                 "id":"maskCanvas",
                                 "events":{
                                    "mouseOver":"__maskCanvas_mouseOver",
                                    "mouseOut":"__maskCanvas_mouseOut"
                                 },
                                 "propertiesFactory":function():Object
                                 {
                                    return {"childDescriptors":[new UIComponentDescriptor({
                                       "type":LocaLabel,
                                       "id":"newsTicker",
                                       "stylesFactory":function():void
                                       {
                                          this.color = 16777215;
                                          this.textAlign = "left";
                                          this.fontSize = 12;
                                       },
                                       "propertiesFactory":function():Object
                                       {
                                          return {
                                             "verticalCenter":2,
                                             "styleName":"fontABlack",
                                             "left":2
                                          };
                                       }
                                    })]};
                                 }
                              });
                              if(!_loc3_)
                              {
                                 addr155:
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§pop().§§slot[1].mx_internal::_documentDescriptor.document = this;
                                    addr163:
                                    if(!_loc3_)
                                    {
                                       addr178:
                                       this.maskCanvas = temp;
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          BindingManager.executeBindings(this,"maskCanvas",this.maskCanvas);
                                       }
                                    }
                                 }
                                 §§goto(addr196);
                              }
                              addr196:
                              return §§pop().§§slot[1];
                              §§push(§§newactivation());
                           }
                           §§push(§§newactivation());
                           if(_loc2_)
                           {
                           }
                           §§goto(addr196);
                        }
                     }
                     §§pop().§§slot[1].left = 4;
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§pop().§§slot[1].addEventListener("mouseOver",this.__maskCanvas_mouseOver);
                           if(_loc3_)
                           {
                           }
                           addr131:
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§goto(addr134);
                           }
                           §§goto(addr163);
                        }
                        addr95:
                        §§pop().§§slot[1].addEventListener("mouseOut",this.__maskCanvas_mouseOut);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr178);
                     }
                     §§goto(addr155);
                  }
                  §§push(§§newactivation());
                  if(_loc2_)
                  {
                     §§goto(addr105);
                  }
                  §§goto(addr163);
               }
               §§pop().§§slot[1].document = this;
               if(!_loc3_)
               {
                  §§goto(addr131);
               }
               §§goto(addr178);
            }
            §§push(§§newactivation());
            if(!(_loc3_ && _loc1_))
            {
               §§goto(addr95);
            }
            §§goto(addr105);
         }
         if(!§§pop().§§slot[1].document)
         {
            if(_loc2_)
            {
               §§goto(addr105);
            }
            §§goto(addr178);
         }
         §§goto(addr131);
      }
      
      public function __maskCanvas_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.tickerPause();
         }
      }
      
      public function __maskCanvas_mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.tickerResume();
         }
      }
      
      private function _EmergencyTV_ToggleButton1_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 23;
            if(_loc3_ || _loc3_)
            {
               _loc1_.height = 23;
               if(!_loc2_)
               {
                  _loc1_.focusEnabled = false;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.setStyle("skinClass",TVDropButtonSkin);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.addEventListener("click",this.__dropButton_click);
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.id = "dropButton";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr128);
            }
            addr122:
            BindingManager.executeBindings(this,"dropButton",this.dropButton);
            §§goto(addr128);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr128);
            }
            §§goto(addr122);
         }
         this.dropButton = _loc1_;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr122);
         }
         addr128:
         return _loc1_;
      }
      
      public function __dropButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.dropButton_clickHandler();
         }
      }
      
      private function _EmergencyTV_NewsComponent1_i() : NewsComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:NewsComponent = new NewsComponent();
         if(_loc3_ || _loc3_)
         {
            _loc1_.bottom = 0;
            if(_loc3_)
            {
               _loc1_.id = "tv";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr85);
                  }
               }
            }
            §§goto(addr79);
         }
         this.tv = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr79:
            BindingManager.executeBindings(this,"tv",this.tv);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      public function ___EmergencyTV_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.onCreationComplete();
         }
      }
      
      private function _EmergencyTV_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc2_)
            {
               §§push(§§newactivation());
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr115);
            }
            addr67:
            §§push(§§newactivation());
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(§§pop().§§slot[1]);
               if(!(_loc2_ && _loc1_))
               {
                  §§push(1);
                  if(_loc3_ || _loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():Function
                     {
                        return Linear.easeNone;
                     },null,"move_ticker.easingFunction");
                     if(_loc3_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_ || Boolean(this))
                        {
                           §§goto(addr115);
                        }
                     }
                     §§goto(addr126);
                  }
                  §§goto(addr119);
               }
               §§goto(addr118);
            }
            §§goto(addr119);
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc2_)
         {
            §§push(0);
            if(!_loc2_)
            {
               §§pop()[§§pop()] = new Binding(this,null,null,"move_ticker.target","newsTicker");
               if(!(_loc2_ && _loc1_))
               {
                  §§goto(addr67);
               }
            }
            §§goto(addr119);
         }
         addr115:
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            addr119:
            §§pop()[2] = new Binding(this,function():Array
            {
               var _loc1_:* = [FilterUtils.createOutlineFilter(0,1.2,false,0.6)];
               return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
            },null,"newsTicker.filters");
            addr126:
            §§push(result);
            addr118:
         }
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get alarm() : BriskMCDynaLib
      {
         return this._92895825alarm;
      }
      
      public function set alarm(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._92895825alarm;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._92895825alarm = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"alarm",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get dropButton() : ToggleButton
      {
         return this._432870145dropButton;
      }
      
      public function set dropButton(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._432870145dropButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._432870145dropButton = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dropButton",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get maskCanvas() : Canvas
      {
         return this._1869907812maskCanvas;
      }
      
      public function set maskCanvas(param1:Canvas) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1869907812maskCanvas;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._1869907812maskCanvas = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"maskCanvas",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get move_ticker() : Move
      {
         return this._301100856move_ticker;
      }
      
      public function set move_ticker(param1:Move) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._301100856move_ticker;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"move_ticker",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._301100856move_ticker = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get newsGroup() : Group
      {
         return this._278873964newsGroup;
      }
      
      public function set newsGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._278873964newsGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._278873964newsGroup = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newsGroup",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get newsTicker() : LocaLabel
      {
         return this._418658237newsTicker;
      }
      
      public function set newsTicker(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._418658237newsTicker;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._418658237newsTicker = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newsTicker",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get tv() : NewsComponent
      {
         return this._3714tv;
      }
      
      public function set tv(param1:NewsComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3714tv;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tv",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._3714tv = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§goto(addr59);
         }
         §§goto(addr65);
      }
   }
}

