package net.bigpoint.cityrama.view.cityWheel.ui.components
{
   import com.greensock.TweenMax;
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
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.core.UIComponent;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.cityWheel.vo.CityWheelRewardVo;
   import net.bigpoint.cityrama.model.cityWheel.vo.CityWheelTabVo;
   import net.bigpoint.cityrama.model.server.vo.server.CityWheelRewardDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigCityWheelBuffDTO;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.WheelComponent;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.SlimProgressBarTimer;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class CityWheelTab extends Group implements IBindingClient
   {
      public static const BUY_SPIN_TOKEN:String = "BUY_SPIN_TOKEN";
      
      public static const BUY_BUFF_TOKEN:String = "BUY_BUFF_TOKEN";
      
      public static const SPIN_WHEEL:String = "SPIN_WHEEL";
      
      public static const COLLECT_REWARDS:String = "COLLECT_REWARDS";
      
      public static const PLAY_SPIN_SOUND_MAIN:String = "PLAY_SPIN_SOUND_MAIN";
      
      public static const PLAY_STOP_SOUND_MAIN:String = "PLAY_STOP_SOUND_MAIN";
      
      public static const PLAY_SPIN_SOUND_BUFF:String = "PLAY_SPIN_SOUND_BUFF";
      
      public static const PLAY_STOP_SOUND_BUFF:String = "PLAY_STOP_SOUND_BUFF";
      
      public static const PLAY_MAIN_SELECTED_SOUND:String = "PLAY_MAIN_SELECTED_SOUND";
      
      public static const PLAY_BUFF_SELECTED_SOUND:String = "PLAY_BUFF_SELECTED_SOUND";
      
      public static const SHOW_INFOLAYER_NO_SPIN:String = "SHOW_INFOLAYER_NO_SPIN";
      
      public static const SHOW_INFOLAYER_NO_BUFF:String = "SHOW_INFOLAYER_NO_BUFF";
      
      public static const SHOW_INFOLAYER_BUFF_LOCKED:String = "SHOW_INFOLAYER_BUFF_LOCKED";
      
      public static const HIDE_INFOLAYER:String = "HIDE_INFOLAYER";
      
      private static const WHEEL_SPEED_FAST_TIME_MAIN:Number = 1;
      
      private static const WHEEL_SPEED_FAST_TIME_BUFF:Number = 0.6;
      
      private static const WHEEL_SPEED_IDLE_TIME_MAIN:Number = 18;
      
      private static const WHEEL_SPEED_IDLE_TIME_BUFF:Number = 10.8;
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         BUY_SPIN_TOKEN = "BUY_SPIN_TOKEN";
         if(_loc1_ || _loc1_)
         {
            BUY_BUFF_TOKEN = "BUY_BUFF_TOKEN";
            if(_loc1_)
            {
               SPIN_WHEEL = "SPIN_WHEEL";
               if(_loc1_ || CityWheelTab)
               {
                  COLLECT_REWARDS = "COLLECT_REWARDS";
                  if(_loc1_ || _loc2_)
                  {
                     PLAY_SPIN_SOUND_MAIN = "PLAY_SPIN_SOUND_MAIN";
                     if(!_loc2_)
                     {
                        PLAY_STOP_SOUND_MAIN = "PLAY_STOP_SOUND_MAIN";
                        if(_loc1_ || CityWheelTab)
                        {
                           PLAY_SPIN_SOUND_BUFF = "PLAY_SPIN_SOUND_BUFF";
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                     }
                     addr127:
                     SHOW_INFOLAYER_NO_BUFF = "SHOW_INFOLAYER_NO_BUFF";
                     if(_loc1_ || CityWheelTab)
                     {
                     }
                     addr154:
                     HIDE_INFOLAYER = "HIDE_INFOLAYER";
                     if(_loc2_)
                     {
                     }
                     addr169:
                     WHEEL_SPEED_IDLE_TIME_MAIN = 18;
                     if(_loc1_)
                     {
                        addr174:
                        WHEEL_SPEED_IDLE_TIME_BUFF = 10.8;
                     }
                     §§goto(addr177);
                  }
                  PLAY_STOP_SOUND_BUFF = "PLAY_STOP_SOUND_BUFF";
                  if(_loc1_ || CityWheelTab)
                  {
                  }
                  §§goto(addr177);
               }
               PLAY_MAIN_SELECTED_SOUND = "PLAY_MAIN_SELECTED_SOUND";
               if(_loc1_ || _loc2_)
               {
                  PLAY_BUFF_SELECTED_SOUND = "PLAY_BUFF_SELECTED_SOUND";
                  if(_loc1_)
                  {
                  }
               }
               addr177:
               return;
            }
            WHEEL_SPEED_FAST_TIME_MAIN = 1;
            if(!_loc2_)
            {
               addr164:
               WHEEL_SPEED_FAST_TIME_BUFF = 0.6;
               if(_loc2_)
               {
               }
               §§goto(addr169);
            }
            §§goto(addr174);
         }
         SHOW_INFOLAYER_BUFF_LOCKED = "SHOW_INFOLAYER_BUFF_LOCKED";
         if(_loc1_ || CityWheelTab)
         {
         }
         §§goto(addr154);
      }
      
      public static const PLAY_REWARD_SOUND:String = "PLAY_REWARD_SOUND";
      
      if(_loc1_)
      {
         SHOW_INFOLAYER_NO_SPIN = "SHOW_INFOLAYER_NO_SPIN";
         if(_loc1_ || CityWheelTab)
         {
            §§goto(addr127);
         }
         §§goto(addr164);
      }
      §§goto(addr127);
      
      private var _1022398728actionButton:MultistateButton;
      
      private var _1184087807buffLockGroup:Group;
      
      private var _513153895bufftokenGroup:Group;
      
      private var _1223187228colorBackgroundBuff:BriskImageDynaLib;
      
      private var _1222878646colorBackgroundMain:BriskImageDynaLib;
      
      private var _973878475eventTimer:SlimProgressBarTimer;
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _1105049158headerTextLabel:LocaLabel;
      
      private var _895124308lockBackgroundBuff:BriskImageDynaLib;
      
      private var _894815726lockBackgroundMain:BriskImageDynaLib;
      
      private var _967110786lockIconBuffLock:BriskImageDynaLib;
      
      private var _76940926lockIconBuffToken:BriskImageDynaLib;
      
      private var _385327133lockIconMain:BriskImageDynaLib;
      
      private var _1849690867plusBuff:BriskImageDynaLib;
      
      private var _1849382285plusMain:BriskImageDynaLib;
      
      private var _895412750spinLockGroup:Group;
      
      private var _140958188tokenBuff:BriskImageDynaLib;
      
      private var _2102140700tokenBuffDeactivated:BriskImageDynaLib;
      
      private var _79273990tokenGroup:Group;
      
      private var _1825295995tokenIconBuff:BriskImageDynaLib;
      
      private var _1825003939tokenIconLock:BriskImageDynaLib;
      
      private var _1824987413tokenIconMain:BriskImageDynaLib;
      
      private var _141266770tokenMain:BriskImageDynaLib;
      
      private var _1025249346tokenMainDeactivated:BriskImageDynaLib;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var _878929322uiInfolayerAlignmentLine2:UiInfolayerAlignmentLine;
      
      private var _1333110194wheelBuff:WheelComponent;
      
      private var _1332801612wheelMain:WheelComponent;
      
      private var _1166052085wheelStateBuffLabel:LocaLabel;
      
      private var _1473106075wheelStateMainLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isRewardAvailable:Boolean;
      
      private var _hasSpinToken:Boolean;
      
      private var _hasBuffToken:Boolean;
      
      private var _data:CityWheelTabVo;
      
      private var _dataDirty:Boolean;
      
      private var _rewardIndexes:Vector.<int>;
      
      private var _buffIndex:int = -1;
      
      private var _drawnRewards:Vector.<CityWheelRewardDTO>;
      
      private var _drawnBuff:ConfigCityWheelBuffDTO;
      
      private var _playJackpotAnimation:Boolean;
      
      private var _disposing:Boolean = false;
      
      private var _mainAnimationHelper:CityWheelAnimationHelper;
      
      private var _buffAnimationHelper:CityWheelAnimationHelper;
      
      private var _respinTriggered:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function CityWheelTab()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_)
         {
            §§push(null);
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  addr131:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[2] = [];
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(§§newactivation());
                     if(_loc4_ || _loc3_)
                     {
                        addr149:
                        §§pop().§§slot[3] = this;
                        if(_loc4_)
                        {
                           addr154:
                           if(_watcherSetupUtil == null)
                           {
                              if(!_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_cityWheel_ui_components_CityWheelTabWatcherSetupUtil");
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       §§push(§§newactivation());
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    addr261:
                                    this.percentWidth = 100;
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                    addr303:
                                    this.addEventListener("creationComplete",this.___CityWheelTab_Group1_creationComplete);
                                    if(!(_loc3_ && _loc1_))
                                    {
                                       addr315:
                                       this.addEventListener("removedFromStage",this.___CityWheelTab_Group1_removedFromStage);
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          addr327:
                                          §§push(§§newactivation());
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
                                          loop2:
                                          while(true)
                                          {
                                             §§push(§§newactivation());
                                             while(§§pop() < §§pop().§§slot[1].length)
                                             {
                                                Binding(bindings[i]).execute();
                                                if(_loc3_ && _loc2_)
                                                {
                                                   break;
                                                }
                                                §§push(§§newactivation());
                                                if(_loc4_)
                                                {
                                                   §§push(§§pop().§§slot[4]);
                                                   if(_loc4_)
                                                   {
                                                      §§push(uint(§§pop() + 1));
                                                      if(!_loc4_)
                                                      {
                                                         continue loop2;
                                                      }
                                                   }
                                                   §§push(§§newactivation());
                                                   if(_loc4_)
                                                   {
                                                      §§pop().§§slot[4] = §§pop();
                                                      if(!(_loc4_ || _loc3_))
                                                      {
                                                         break;
                                                      }
                                                      continue loop0;
                                                   }
                                                   continue;
                                                }
                                                continue loop1;
                                             }
                                             return;
                                          }
                                       }
                                    }
                                 }
                              }
                              addr271:
                              this.percentHeight = 100;
                              if(_loc4_ || _loc3_)
                              {
                              }
                              addr291:
                              this.mxmlContent = [this._CityWheelTab_VGroup1_c()];
                              if(_loc3_ && _loc1_)
                              {
                              }
                              §§goto(addr303);
                           }
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return CityWheelTab[param1];
                           },bindings,watchers);
                           if(_loc3_ && _loc1_)
                           {
                           }
                           §§goto(addr261);
                        }
                        this.top = -18;
                        if(_loc4_ || Boolean(this))
                        {
                           §§goto(addr291);
                        }
                        §§goto(addr261);
                     }
                     §§pop().§§slot[4] = 0;
                     §§goto(addr261);
                  }
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(!_loc3_)
                  {
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_ || _loc3_)
                     {
                     }
                     §§goto(addr271);
                  }
                  §§goto(addr261);
               }
               addr76:
               this.mx_internal::_bindingsByDestination = {};
               if(_loc4_ || _loc2_)
               {
                  addr86:
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(!(_loc3_ && _loc3_))
                  {
                     super();
                     if(_loc4_)
                     {
                        mx_internal::_document = this;
                        if(!_loc3_)
                        {
                           addr109:
                           §§push(§§newactivation());
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§pop().§§slot[1] = this._CityWheelTab_bindingsSetup();
                              if(_loc4_)
                              {
                              }
                              §§goto(addr261);
                           }
                           §§goto(addr149);
                        }
                        §§goto(addr315);
                     }
                     §§goto(addr149);
                  }
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr131);
                  }
               }
               §§goto(addr327);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc3_))
            {
               this._rewardIndexes = new Vector.<int>(0);
               if(_loc4_ || _loc3_)
               {
                  this.mx_internal::_bindings = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_watchers = [];
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr76);
                     }
                  }
                  §§goto(addr154);
               }
               §§goto(addr109);
            }
            §§goto(addr86);
         }
         §§pop().§§slot[5]["init"](null);
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr154);
         }
         §§goto(addr131);
      }
      
      private static function lockWheel(param1:WheelComponent, param2:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || param2)
         {
            if(param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr52);
         }
         §§push(param1);
         if(_loc4_)
         {
            §§goto(addr51);
         }
         §§push(1);
         if(_loc4_ || _loc3_)
         {
         }
         addr51:
         if(!param2)
         {
            §§push(0.3);
            if(_loc4_)
            {
               §§push(§§pop());
            }
         }
         §§pop().alpha = §§pop();
         addr52:
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            CityWheelTab._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.headerTextLabel.text = LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.headline.capital");
            if(_loc2_ && Boolean(param1))
            {
            }
            addr66:
            this.initAnimationHelpers();
            §§goto(addr68);
         }
         §§push(this.actionButton);
         if(!_loc2_)
         {
            §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.button.spin"));
            if(!_loc2_)
            {
               §§pop().label = §§pop();
               if(_loc3_)
               {
                  §§push(this.actionButton);
               }
               addr68:
               return;
            }
            addr63:
            §§pop().toolTip = §§pop();
            if(_loc3_)
            {
            }
            §§goto(addr66);
         }
         §§goto(addr63);
         §§push(LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.actionbutton.spinit"));
      }
      
      private function initAnimationHelpers() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:CityWheelAnimationSettingsVo = null;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this._mainAnimationHelper == null)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_ = new CityWheelAnimationSettingsVo();
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.idleAnimationDuration = WHEEL_SPEED_IDLE_TIME_MAIN;
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.spinAnimationCycleDuration = WHEEL_SPEED_FAST_TIME_MAIN;
                        if(_loc3_)
                        {
                        }
                     }
                     _loc1_.spinDecelerationDuration = 3;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        this._mainAnimationHelper = new CityWheelAnimationHelper(this.wheelMain,_loc1_);
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this._mainAnimationHelper.init();
               }
            }
            if(this._buffAnimationHelper == null)
            {
            }
            §§goto(addr143);
         }
         _loc1_ = new CityWheelAnimationSettingsVo();
         if(!_loc3_)
         {
            _loc1_.idleAnimationDuration = WHEEL_SPEED_IDLE_TIME_BUFF;
            if(_loc2_)
            {
               _loc1_.spinAnimationCycleDuration = WHEEL_SPEED_FAST_TIME_BUFF;
               if(_loc2_)
               {
               }
               addr140:
               this._buffAnimationHelper.init();
               §§goto(addr143);
            }
         }
         _loc1_.spinDecelerationDuration = 3;
         if(_loc2_ || Boolean(_loc1_))
         {
            this._buffAnimationHelper = new CityWheelAnimationHelper(this.wheelBuff,_loc1_);
            if(_loc3_ && Boolean(this))
            {
            }
            addr143:
            return;
         }
         §§goto(addr140);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.commitProperties();
            if(_loc1_ || _loc2_)
            {
               §§push(this._dataDirty);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(§§pop());
                     if(_loc1_)
                     {
                        if(§§pop())
                        {
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§pop();
                              if(_loc1_ || _loc1_)
                              {
                                 §§push(Boolean(this._data));
                                 if(_loc2_)
                                 {
                                 }
                              }
                              addr130:
                              this._dataDirty = false;
                              if(!_loc2_)
                              {
                                 this.wheelMain.dataGroup.dataProvider = this._data.rewardData;
                                 if(_loc1_)
                                 {
                                    addr144:
                                    this.wheelBuff.dataGroup.dataProvider = this._data.buffData;
                                    if(_loc2_ && _loc2_)
                                    {
                                    }
                                    addr205:
                                    this._mainAnimationHelper.init();
                                    if(_loc1_ || Boolean(this))
                                    {
                                       addr215:
                                       this._buffAnimationHelper.init();
                                    }
                                 }
                              }
                              this.initAnimationHelpers();
                              if(_loc1_)
                              {
                                 §§goto(addr205);
                              }
                           }
                           addr114:
                           if(§§pop())
                           {
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§goto(addr122);
                              }
                              else
                              {
                                 §§goto(addr144);
                              }
                           }
                           else
                           {
                              §§goto(addr130);
                           }
                           §§goto(addr130);
                        }
                     }
                     addr91:
                     if(!§§pop())
                     {
                        if(_loc1_ || _loc2_)
                        {
                           §§pop();
                           if(!_loc2_)
                           {
                              addr109:
                              §§push(this.isWheelBuffSpinning);
                              if(_loc1_)
                              {
                              }
                           }
                           addr122:
                           return;
                        }
                     }
                     §§goto(addr114);
                  }
                  addr113:
                  §§goto(addr114);
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(this.isWheelMainSpinning);
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(§§pop());
                        if(_loc2_)
                        {
                        }
                        §§goto(addr113);
                     }
                     §§goto(addr91);
                     §§push(§§pop());
                  }
                  §§goto(addr109);
               }
            }
            this._hasSpinToken = this._data.numSpinTokens > 0;
            if(!(_loc2_ && Boolean(this)))
            {
               this._hasBuffToken = this._data.numBuffTokens > 0;
               if(_loc1_ || Boolean(this))
               {
                  this.setWheelStates();
                  if(_loc1_)
                  {
                     this.setTimer();
                     if(!_loc2_)
                     {
                        §§goto(addr130);
                     }
                  }
               }
            }
            §§goto(addr215);
         }
      }
      
      private function setTimer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._disposing)
            {
               if(_loc1_)
               {
                  return;
               }
               addr29:
               §§push(this.eventTimer);
               if(!_loc2_)
               {
                  §§pop().data = this._data.availabilityTimer;
                  if(_loc1_ || _loc2_)
                  {
                  }
               }
               addr53:
               §§push(LocaUtils);
               §§push("rcl.tooltips.citywheel");
               §§push("rcl.tooltips.citywheel.timeline");
               §§push(LocaUtils);
               §§push(this._data.availabilityTimer.targetTime);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop() - this._data.availabilityTimer.currentTime);
                  if(_loc1_ || Boolean(this))
                  {
                  }
                  addr89:
                  §§pop().toolTip = §§pop().getString(§§pop(),§§pop(),[§§pop().getDurationHM(§§pop())]);
                  if(_loc1_ || _loc2_)
                  {
                     addr100:
                     TweenMax.delayedCall(60,this.setTimer);
                  }
               }
               §§goto(addr89);
               §§push(§§pop() / 1000);
            }
            else if(this._data.availabilityTimer)
            {
               if(!_loc2_)
               {
                  §§goto(addr29);
               }
               §§goto(addr100);
            }
            return;
         }
         §§goto(addr53);
         §§push(this.eventTimer);
      }
      
      private function setWheelStates() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this.isWheelMainSpinning);
            if(_loc2_ || _loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_ || _loc1_)
                  {
                     return;
                  }
                  addr158:
               }
               else
               {
                  this.enableMainWheel();
                  if(_loc2_)
                  {
                     this.enableBuffWheel();
                     if(!_loc1_)
                     {
                        lockWheel(this.wheelMain,this._hasSpinToken);
                        if(_loc1_)
                        {
                        }
                     }
                     addr121:
                     this.tokenGroup.toolTip = LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.spintoken.userhasnt");
                     if(!(_loc1_ && _loc2_))
                     {
                        §§push(this.flavourLabel);
                        if(!(_loc1_ && _loc1_))
                        {
                           §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.flavour.noSpin"));
                           if(!_loc1_)
                           {
                              §§pop().text = §§pop();
                              if(_loc2_ || _loc2_)
                              {
                                 §§goto(addr158);
                              }
                              else
                              {
                                 addr219:
                                 §§push(this.flavourLabel);
                                 if(!(_loc2_ || _loc1_))
                                 {
                                    addr215:
                                    §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.flavour.noBuff"));
                                 }
                                 §§pop().text = §§pop();
                              }
                           }
                           addr209:
                           §§pop().text = §§pop();
                           if(_loc2_)
                           {
                           }
                        }
                        §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.flavour.bothAvailable"));
                        if(!(_loc1_ && _loc2_))
                        {
                           §§goto(addr209);
                        }
                        else
                        {
                           §§goto(addr219);
                        }
                     }
                  }
                  addr172:
                  §§push(this._hasBuffToken);
               }
               §§goto(addr220);
            }
            addr174:
            if(§§pop())
            {
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr219);
               }
               addr220:
               return;
            }
            §§push(this.flavourLabel);
            §§goto(addr215);
         }
         §§push(§§findproperty(lockWheel));
         §§push(this.wheelBuff);
         if(_loc2_ || _loc2_)
         {
            §§push(this._hasSpinToken);
            if(!_loc1_)
            {
               §§push(§§pop());
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(!(_loc1_ && _loc1_))
                     {
                        §§pop();
                     }
                  }
               }
            }
            addr94:
            §§pop().lockWheel(§§pop(),§§pop());
            if(_loc2_ || _loc2_)
            {
               §§push(this._hasSpinToken);
               if(_loc2_)
               {
                  if(!§§pop())
                  {
                     if(!(_loc1_ && Boolean(this)))
                     {
                        §§goto(addr121);
                     }
                     §§goto(addr219);
                  }
                  else
                  {
                     this.tokenGroup.toolTip = LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.spintoken.userhas",[this._data.numSpinTokens]);
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr121);
               }
               §§goto(addr174);
            }
            §§goto(addr172);
         }
         §§push(this._hasBuffToken);
         if(!_loc1_)
         {
            §§push(§§pop());
         }
         §§goto(addr94);
      }
      
      private function enableMainWheel() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc1_))
         {
            this.tokenMain.visible = this.tokenMain.includeInLayout = this._hasSpinToken;
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(this.lockBackgroundMain);
               §§push(this.lockBackgroundMain);
               §§push(this._hasSpinToken);
               if(_loc2_ || _loc3_)
               {
                  §§push(!§§pop());
               }
               var _loc1_:*;
               §§pop().includeInLayout = _loc1_ = §§pop();
               §§pop().visible = _loc1_;
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(this.lockIconMain);
                  §§push(this.lockIconMain);
                  §§push(this._hasSpinToken);
                  if(_loc2_)
                  {
                     §§push(!§§pop());
                  }
                  §§pop().visible = §§pop().includeInLayout = §§pop();
                  if(_loc2_)
                  {
                     this.spinLockGroup.mouseChildren = _loc1_ = !this._hasSpinToken;
                     this.spinLockGroup.mouseEnabled = _loc1_;
                     if(_loc2_)
                     {
                     }
                     addr127:
                     this.actionButton.enabled = this._hasSpinToken;
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr221:
                     this.wheelStateMainLabel.text = LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.mainWheel.status.inActive");
                     addr222:
                     return;
                     addr215:
                     addr217:
                  }
                  addr189:
                  §§goto(addr222);
               }
               addr171:
               §§push(this.wheelStateMainLabel);
               if(!_loc3_)
               {
                  §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.mainWheel.status.active"));
                  if(!(_loc3_ && _loc1_))
                  {
                     §§pop().text = §§pop();
                     if(_loc2_)
                     {
                        §§goto(addr189);
                     }
                     else
                     {
                        §§goto(addr215);
                     }
                  }
                  §§goto(addr221);
               }
               §§goto(addr217);
            }
            §§push(this.tokenMainDeactivated);
            §§push(this.tokenMainDeactivated);
            §§push(this._hasSpinToken);
            if(!_loc3_)
            {
               §§push(!§§pop());
            }
            §§pop().includeInLayout = _loc1_ = §§pop();
            §§pop().visible = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr127);
            }
            addr149:
            §§push(this.tokenIconMain);
            if(!_loc3_)
            {
               §§push(this.colorBackgroundMain);
               if(!(_loc3_ && _loc1_))
               {
                  §§pop().alpha = _loc1_ = 1;
                  §§pop().alpha = _loc1_;
                  if(_loc2_)
                  {
                     §§goto(addr171);
                  }
               }
               §§goto(addr127);
            }
            else
            {
               addr199:
               §§push(this.colorBackgroundMain);
            }
            §§pop().alpha = _loc1_ = 0.3;
            §§pop().alpha = _loc1_;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr127);
         }
         if(this._hasSpinToken)
         {
            if(_loc2_ || _loc2_)
            {
               §§goto(addr149);
            }
            §§goto(addr171);
         }
         else
         {
            §§push(this.tokenIconMain);
         }
         §§goto(addr199);
      }
      
      private function enableBuffWheel() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this._data.numBuffTokens > 0)
            {
               if(!_loc3_)
               {
                  §§push(this._hasSpinToken);
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           this.bufftokenGroup.toolTip = LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.bufftoken.userhas",[this._data.numBuffTokens]);
                           if(_loc2_ || Boolean(this))
                           {
                              addr103:
                              §§push(this._hasSpinToken);
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§push(§§pop());
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    addr139:
                                    if(§§pop())
                                    {
                                       addr769:
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          addr147:
                                          §§push(this.tokenIconBuff);
                                          if(_loc2_ || Boolean(this))
                                          {
                                             §§push(this.colorBackgroundBuff);
                                             if(!_loc3_)
                                             {
                                                §§pop().alpha = §§pop().alpha = 1;
                                                if(_loc2_)
                                                {
                                                }
                                                addr1170:
                                                return;
                                                addr608:
                                             }
                                          }
                                          addr613:
                                          §§pop().alpha = §§pop().alpha = 0.3;
                                          if(!_loc3_)
                                          {
                                             §§push(this._hasSpinToken);
                                          }
                                       }
                                       §§push(this.lockBackgroundBuff);
                                       if(!_loc3_)
                                       {
                                          addr1075:
                                          §§push(this.lockBackgroundBuff);
                                          if(!(_loc3_ && _loc2_))
                                          {
                                             §§push(true);
                                             if(_loc2_)
                                             {
                                                §§push(§§pop());
                                                if(_loc2_ || Boolean(this))
                                                {
                                                   var _loc1_:* = §§pop();
                                                   addr1078:
                                                   if(_loc2_ || Boolean(_loc1_))
                                                   {
                                                      addr801:
                                                      §§pop().includeInLayout = §§pop();
                                                      if(_loc2_ || Boolean(this))
                                                      {
                                                         §§push(_loc1_);
                                                         if(_loc2_ || Boolean(_loc1_))
                                                         {
                                                            if(_loc2_)
                                                            {
                                                               addr820:
                                                               §§pop().visible = §§pop();
                                                               if(!(_loc3_ && Boolean(_loc1_)))
                                                               {
                                                                  addr828:
                                                                  this.buffLockGroup.mouseEnabled = this.buffLockGroup.mouseChildren = true;
                                                                  addr1021:
                                                                  if(!(_loc3_ && Boolean(this)))
                                                                  {
                                                                     §§push(this.plusBuff);
                                                                     if(!_loc3_)
                                                                     {
                                                                        addr1039:
                                                                        §§push(this.plusBuff);
                                                                        if(!_loc3_)
                                                                        {
                                                                           addr854:
                                                                           §§push(true);
                                                                           if(_loc2_ || _loc3_)
                                                                           {
                                                                              addr862:
                                                                              §§push(§§pop());
                                                                              if(_loc2_ || _loc2_)
                                                                              {
                                                                                 _loc1_ = §§pop();
                                                                                 addr1042:
                                                                                 if(!(_loc3_ && Boolean(this)))
                                                                                 {
                                                                                    addr878:
                                                                                    §§pop().includeInLayout = §§pop();
                                                                                    if(_loc2_ || _loc2_)
                                                                                    {
                                                                                       §§push(_loc1_);
                                                                                       if(!(_loc3_ && Boolean(this)))
                                                                                       {
                                                                                          addr1045:
                                                                                          if(_loc2_ || _loc2_)
                                                                                          {
                                                                                             §§pop().visible = §§pop();
                                                                                             if(!_loc3_)
                                                                                             {
                                                                                                addr1026:
                                                                                                §§push(this.lockIconBuffToken);
                                                                                                if(!_loc3_)
                                                                                                {
                                                                                                   §§push(this.lockIconBuffToken);
                                                                                                   if(_loc2_)
                                                                                                   {
                                                                                                      §§push(true);
                                                                                                      if(!_loc3_)
                                                                                                      {
                                                                                                         addr1029:
                                                                                                         §§push(§§pop());
                                                                                                         if(!(_loc3_ && _loc3_))
                                                                                                         {
                                                                                                            addr924:
                                                                                                            _loc1_ = §§pop();
                                                                                                            if(_loc2_)
                                                                                                            {
                                                                                                               §§pop().includeInLayout = §§pop();
                                                                                                               addr1031:
                                                                                                               if(!(_loc3_ && _loc1_))
                                                                                                               {
                                                                                                                  addr1032:
                                                                                                                  §§push(_loc1_);
                                                                                                                  if(_loc2_ || _loc3_)
                                                                                                                  {
                                                                                                                     addr943:
                                                                                                                     if(_loc2_ || _loc3_)
                                                                                                                     {
                                                                                                                        §§pop().visible = §§pop();
                                                                                                                        addr1125:
                                                                                                                        if(_loc2_ || _loc2_)
                                                                                                                        {
                                                                                                                           addr1147:
                                                                                                                           §§push(this.tokenBuffDeactivated);
                                                                                                                           if(_loc2_)
                                                                                                                           {
                                                                                                                              addr1149:
                                                                                                                              §§push(this.tokenBuffDeactivated);
                                                                                                                              if(!_loc3_)
                                                                                                                              {
                                                                                                                                 addr967:
                                                                                                                                 §§push(true);
                                                                                                                                 if(!(_loc3_ && Boolean(this)))
                                                                                                                                 {
                                                                                                                                    addr975:
                                                                                                                                    §§push(§§pop());
                                                                                                                                    if(_loc2_)
                                                                                                                                    {
                                                                                                                                       _loc1_ = §§pop();
                                                                                                                                       addr1152:
                                                                                                                                       if(_loc2_)
                                                                                                                                       {
                                                                                                                                          addr981:
                                                                                                                                          §§pop().includeInLayout = §§pop();
                                                                                                                                          if(_loc2_)
                                                                                                                                          {
                                                                                                                                             §§push(_loc1_);
                                                                                                                                             if(_loc2_)
                                                                                                                                             {
                                                                                                                                                if(!_loc3_)
                                                                                                                                                {
                                                                                                                                                   addr990:
                                                                                                                                                   §§pop().visible = §§pop();
                                                                                                                                                   addr1089:
                                                                                                                                                   if(!_loc3_)
                                                                                                                                                   {
                                                                                                                                                      §§push(this.wheelStateBuffLabel);
                                                                                                                                                      if(_loc2_ || _loc2_)
                                                                                                                                                      {
                                                                                                                                                         addr1169:
                                                                                                                                                         §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.buffWheel.status.inActive"));
                                                                                                                                                         if(!(_loc3_ && _loc1_))
                                                                                                                                                         {
                                                                                                                                                            §§pop().text = §§pop();
                                                                                                                                                            if(!(_loc2_ || _loc3_))
                                                                                                                                                            {
                                                                                                                                                               addr1071:
                                                                                                                                                               §§push(this.lockBackgroundBuff);
                                                                                                                                                            }
                                                                                                                                                         }
                                                                                                                                                         §§pop().text = §§pop();
                                                                                                                                                      }
                                                                                                                                                      addr1165:
                                                                                                                                                      §§goto(addr1169);
                                                                                                                                                      §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.buffWheel.status.locked"));
                                                                                                                                                   }
                                                                                                                                                   this.buffLockGroup.mouseEnabled = this.buffLockGroup.mouseChildren = true;
                                                                                                                                                   if(_loc2_ || Boolean(this))
                                                                                                                                                   {
                                                                                                                                                   }
                                                                                                                                                }
                                                                                                                                                addr1155:
                                                                                                                                                §§pop().visible = §§pop();
                                                                                                                                                if(_loc3_ && _loc2_)
                                                                                                                                                {
                                                                                                                                                }
                                                                                                                                             }
                                                                                                                                             addr1154:
                                                                                                                                             §§goto(addr1155);
                                                                                                                                          }
                                                                                                                                          addr1153:
                                                                                                                                          §§goto(addr1154);
                                                                                                                                          §§push(_loc1_);
                                                                                                                                       }
                                                                                                                                       §§pop().includeInLayout = §§pop();
                                                                                                                                       §§goto(addr1153);
                                                                                                                                    }
                                                                                                                                    addr1151:
                                                                                                                                    _loc1_ = §§pop();
                                                                                                                                    §§goto(addr1152);
                                                                                                                                 }
                                                                                                                                 addr1150:
                                                                                                                                 §§goto(addr1151);
                                                                                                                                 §§push(§§pop());
                                                                                                                              }
                                                                                                                              §§goto(addr1150);
                                                                                                                              §§push(true);
                                                                                                                           }
                                                                                                                           §§goto(addr1149);
                                                                                                                           §§push(this.tokenBuffDeactivated);
                                                                                                                        }
                                                                                                                        this.tokenIconLock.includeInLayout = _loc1_ = true;
                                                                                                                        this.tokenIconLock.visible = _loc1_;
                                                                                                                        if(!_loc3_)
                                                                                                                        {
                                                                                                                           addr1138:
                                                                                                                           §§goto(addr1147);
                                                                                                                           §§push(this.tokenBuffDeactivated);
                                                                                                                        }
                                                                                                                     }
                                                                                                                  }
                                                                                                                  §§pop().visible = §§pop();
                                                                                                                  if(!_loc3_)
                                                                                                                  {
                                                                                                                     addr1035:
                                                                                                                     §§push(this.plusBuff);
                                                                                                                  }
                                                                                                               }
                                                                                                               §§goto(addr1032);
                                                                                                            }
                                                                                                            addr1030:
                                                                                                            §§goto(addr1031);
                                                                                                            §§push(_loc1_);
                                                                                                         }
                                                                                                         §§pop().includeInLayout = §§pop();
                                                                                                         §§goto(addr1030);
                                                                                                      }
                                                                                                      addr1028:
                                                                                                      _loc1_ = §§pop();
                                                                                                      §§goto(addr1029);
                                                                                                   }
                                                                                                   addr1027:
                                                                                                   §§goto(addr1028);
                                                                                                   §§push(§§pop());
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   addr1024:
                                                                                                   §§push(this.lockIconBuffToken);
                                                                                                }
                                                                                                §§goto(addr1027);
                                                                                                §§push(false);
                                                                                             }
                                                                                          }
                                                                                          §§pop().visible = §§pop();
                                                                                          if(_loc2_ || _loc2_)
                                                                                          {
                                                                                             addr1060:
                                                                                             this.tokenBuff.includeInLayout = _loc1_ = false;
                                                                                             addr1063:
                                                                                             this.tokenBuff.visible = _loc1_;
                                                                                             if(_loc2_ || _loc1_)
                                                                                             {
                                                                                                §§goto(addr1071);
                                                                                             }
                                                                                             §§goto(addr1138);
                                                                                          }
                                                                                          §§goto(addr1125);
                                                                                       }
                                                                                       addr1044:
                                                                                       §§goto(addr1045);
                                                                                    }
                                                                                    addr1043:
                                                                                    §§goto(addr1044);
                                                                                    §§push(_loc1_);
                                                                                 }
                                                                                 §§pop().includeInLayout = §§pop();
                                                                                 §§goto(addr1043);
                                                                              }
                                                                              addr1041:
                                                                              _loc1_ = §§pop();
                                                                              §§goto(addr1042);
                                                                           }
                                                                           addr1040:
                                                                           §§goto(addr1041);
                                                                           §§push(§§pop());
                                                                        }
                                                                        §§goto(addr1040);
                                                                        §§push(false);
                                                                     }
                                                                     §§goto(addr1039);
                                                                     §§push(this.plusBuff);
                                                                  }
                                                               }
                                                               §§goto(addr1170);
                                                            }
                                                            addr1081:
                                                            §§pop().visible = §§pop();
                                                            if(_loc2_ || _loc2_)
                                                            {
                                                               §§goto(addr1089);
                                                            }
                                                         }
                                                         addr1080:
                                                         §§goto(addr1081);
                                                      }
                                                      addr1079:
                                                      §§goto(addr1080);
                                                      §§push(_loc1_);
                                                   }
                                                   §§pop().includeInLayout = §§pop();
                                                   §§goto(addr1079);
                                                }
                                                addr1077:
                                                _loc1_ = §§pop();
                                                §§goto(addr1078);
                                             }
                                             addr1076:
                                             §§goto(addr1077);
                                             §§push(§§pop());
                                          }
                                          §§goto(addr1076);
                                          §§push(true);
                                       }
                                       §§goto(addr1075);
                                       §§push(this.lockBackgroundBuff);
                                    }
                                    else
                                    {
                                       §§push(this.tokenIconBuff);
                                    }
                                    §§goto(addr613);
                                    §§push(this.colorBackgroundBuff);
                                 }
                              }
                              §§pop();
                              if(!_loc3_)
                              {
                                 §§push(this._hasBuffToken);
                                 if(_loc3_ && _loc1_)
                                 {
                                 }
                                 §§goto(addr139);
                              }
                              addr66:
                           }
                           addr1114:
                           this.lockIconBuffLock.includeInLayout = _loc1_ = true;
                           addr1117:
                           this.lockIconBuffLock.visible = _loc1_;
                           if(!(_loc3_ && _loc2_))
                           {
                              §§goto(addr1125);
                           }
                           §§goto(addr1138);
                        }
                        addr1163:
                        §§goto(addr1165);
                        §§push(this.wheelStateBuffLabel);
                     }
                     else
                     {
                        this.bufftokenGroup.toolTip = LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.bufftoken.userhasbutlocked",[this._data.numBuffTokens]);
                        if(_loc2_ || Boolean(this))
                        {
                           §§goto(addr66);
                        }
                     }
                     addr627:
                     §§push(this.lockIconBuffLock);
                     if(_loc2_)
                     {
                        addr631:
                        §§push(this.lockIconBuffLock);
                        if(_loc2_)
                        {
                           §§push(false);
                           if(_loc2_ || _loc3_)
                           {
                              §§push(§§pop());
                              if(_loc2_)
                              {
                                 addr646:
                                 _loc1_ = §§pop();
                                 if(!_loc3_)
                                 {
                                    addr649:
                                    §§pop().includeInLayout = §§pop();
                                    if(!_loc3_)
                                    {
                                       §§push(_loc1_);
                                       if(!_loc3_)
                                       {
                                          addr655:
                                          if(_loc2_ || _loc1_)
                                          {
                                             addr663:
                                             §§pop().visible = §§pop();
                                             if(_loc2_)
                                             {
                                             }
                                             §§goto(addr1021);
                                          }
                                       }
                                    }
                                    §§goto(addr1117);
                                 }
                              }
                           }
                        }
                     }
                     §§goto(addr1114);
                  }
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     §§goto(addr139);
                  }
               }
               addr666:
               §§push(this.tokenIconLock);
               if(_loc2_)
               {
                  §§push(this.tokenIconLock);
                  if(!_loc3_)
                  {
                     addr674:
                     §§push(false);
                     if(_loc2_)
                     {
                        §§push(§§pop());
                        if(!(_loc3_ && _loc2_))
                        {
                           addr685:
                           _loc1_ = §§pop();
                           if(_loc2_ || _loc3_)
                           {
                              addr693:
                              §§pop().includeInLayout = §§pop();
                              if(!_loc3_)
                              {
                                 addr696:
                                 §§push(_loc1_);
                                 if(_loc2_ || _loc3_)
                                 {
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       addr712:
                                       §§pop().visible = §§pop();
                                       if(_loc2_)
                                       {
                                          §§push(this.tokenBuff);
                                          if(_loc2_)
                                          {
                                             §§push(this.tokenBuff);
                                             if(!_loc3_)
                                             {
                                                §§push(false);
                                                if(_loc2_)
                                                {
                                                   §§push(§§pop());
                                                   if(_loc2_)
                                                   {
                                                      addr729:
                                                      _loc1_ = §§pop();
                                                      if(_loc2_ || _loc3_)
                                                      {
                                                         addr737:
                                                         §§pop().includeInLayout = §§pop();
                                                         if(_loc2_ || _loc2_)
                                                         {
                                                            §§push(_loc1_);
                                                            if(!(_loc3_ && _loc1_))
                                                            {
                                                               if(!(_loc3_ && _loc3_))
                                                               {
                                                                  §§pop().visible = §§pop();
                                                                  if(_loc2_ || _loc1_)
                                                                  {
                                                                     §§goto(addr769);
                                                                  }
                                                                  §§goto(addr1170);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr1063);
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr1060);
                                       }
                                       §§goto(addr1089);
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               §§goto(addr1125);
            }
            else
            {
               §§push(this._hasSpinToken);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        this.bufftokenGroup.toolTip = LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.bufftoken.userhasnt");
                        if(!(_loc3_ && _loc2_))
                        {
                           §§goto(addr103);
                        }
                        addr295:
                        §§push(this.lockIconBuffLock);
                        if(_loc2_)
                        {
                           §§push(this.lockIconBuffLock);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(false);
                              if(_loc2_ || _loc1_)
                              {
                                 §§push(§§pop());
                                 if(!_loc3_)
                                 {
                                    _loc1_ = §§pop();
                                    if(_loc2_)
                                    {
                                       §§pop().includeInLayout = §§pop();
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          §§push(_loc1_);
                                          if(_loc2_ || _loc3_)
                                          {
                                             if(_loc2_)
                                             {
                                                §§pop().visible = §§pop();
                                                if(!_loc3_)
                                                {
                                                   §§push(this.lockIconBuffToken);
                                                   if(!(_loc3_ && Boolean(this)))
                                                   {
                                                      §§push(this.lockIconBuffToken);
                                                      if(_loc2_)
                                                      {
                                                         §§push(false);
                                                         if(!(_loc3_ && _loc2_))
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc2_)
                                                            {
                                                               _loc1_ = §§pop();
                                                               if(!(_loc3_ && Boolean(this)))
                                                               {
                                                                  §§pop().includeInLayout = §§pop();
                                                                  if(!(_loc3_ && _loc1_))
                                                                  {
                                                                     §§push(_loc1_);
                                                                     if(!(_loc3_ && Boolean(this)))
                                                                     {
                                                                        if(!(_loc3_ && _loc1_))
                                                                        {
                                                                           §§pop().visible = §§pop();
                                                                           if(!_loc3_)
                                                                           {
                                                                              §§push(this.tokenBuffDeactivated);
                                                                              if(_loc2_ || _loc2_)
                                                                              {
                                                                                 §§push(this.tokenBuffDeactivated);
                                                                                 if(_loc2_)
                                                                                 {
                                                                                    §§push(false);
                                                                                    if(!(_loc3_ && _loc1_))
                                                                                    {
                                                                                       §§push(§§pop());
                                                                                       if(!(_loc3_ && _loc3_))
                                                                                       {
                                                                                          _loc1_ = §§pop();
                                                                                          if(_loc2_)
                                                                                          {
                                                                                             §§pop().includeInLayout = §§pop();
                                                                                             if(_loc2_ || _loc3_)
                                                                                             {
                                                                                                §§push(_loc1_);
                                                                                                if(!_loc3_)
                                                                                                {
                                                                                                   if(!_loc3_)
                                                                                                   {
                                                                                                      §§pop().visible = §§pop();
                                                                                                      if(!(_loc3_ && _loc3_))
                                                                                                      {
                                                                                                         §§push(this.plusBuff);
                                                                                                         if(!(_loc3_ && Boolean(this)))
                                                                                                         {
                                                                                                            §§push(this.plusBuff);
                                                                                                            if(!(_loc3_ && _loc2_))
                                                                                                            {
                                                                                                               §§push(true);
                                                                                                               if(_loc2_)
                                                                                                               {
                                                                                                                  §§push(§§pop());
                                                                                                                  if(!_loc3_)
                                                                                                                  {
                                                                                                                     _loc1_ = §§pop();
                                                                                                                     if(_loc2_ || _loc1_)
                                                                                                                     {
                                                                                                                        §§pop().includeInLayout = §§pop();
                                                                                                                        if(!(_loc3_ && _loc2_))
                                                                                                                        {
                                                                                                                           §§push(_loc1_);
                                                                                                                           if(_loc2_ || _loc3_)
                                                                                                                           {
                                                                                                                              if(_loc2_ || _loc2_)
                                                                                                                              {
                                                                                                                                 §§pop().visible = §§pop();
                                                                                                                                 if(!(_loc3_ && _loc3_))
                                                                                                                                 {
                                                                                                                                    this.plusBuff.includeInLayout = _loc1_ = true;
                                                                                                                                    this.plusMain.visible = _loc1_;
                                                                                                                                    if(!(_loc3_ && _loc1_))
                                                                                                                                    {
                                                                                                                                       §§push(this.tokenIconLock);
                                                                                                                                       if(_loc2_ || _loc3_)
                                                                                                                                       {
                                                                                                                                          §§push(this.tokenIconLock);
                                                                                                                                          if(_loc2_)
                                                                                                                                          {
                                                                                                                                             §§push(false);
                                                                                                                                             if(_loc2_)
                                                                                                                                             {
                                                                                                                                                §§push(§§pop());
                                                                                                                                                if(!_loc3_)
                                                                                                                                                {
                                                                                                                                                   _loc1_ = §§pop();
                                                                                                                                                   if(_loc2_)
                                                                                                                                                   {
                                                                                                                                                      §§pop().includeInLayout = §§pop();
                                                                                                                                                      if(_loc2_)
                                                                                                                                                      {
                                                                                                                                                         §§push(_loc1_);
                                                                                                                                                         if(_loc2_ || _loc3_)
                                                                                                                                                         {
                                                                                                                                                            if(!(_loc3_ && Boolean(this)))
                                                                                                                                                            {
                                                                                                                                                               §§pop().visible = §§pop();
                                                                                                                                                               if(_loc2_)
                                                                                                                                                               {
                                                                                                                                                                  addr590:
                                                                                                                                                                  §§push(this.wheelStateBuffLabel);
                                                                                                                                                                  if(!_loc3_)
                                                                                                                                                                  {
                                                                                                                                                                     §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.buffWheel.status.active"));
                                                                                                                                                                     if(_loc2_ || Boolean(this))
                                                                                                                                                                     {
                                                                                                                                                                        §§pop().text = §§pop();
                                                                                                                                                                        if(!_loc3_)
                                                                                                                                                                        {
                                                                                                                                                                           §§goto(addr608);
                                                                                                                                                                        }
                                                                                                                                                                     }
                                                                                                                                                                     §§goto(addr1169);
                                                                                                                                                                  }
                                                                                                                                                                  §§goto(addr1165);
                                                                                                                                                               }
                                                                                                                                                               §§goto(addr1138);
                                                                                                                                                            }
                                                                                                                                                            else
                                                                                                                                                            {
                                                                                                                                                               §§goto(addr712);
                                                                                                                                                            }
                                                                                                                                                         }
                                                                                                                                                      }
                                                                                                                                                      else
                                                                                                                                                      {
                                                                                                                                                         §§goto(addr696);
                                                                                                                                                      }
                                                                                                                                                      §§goto(addr1125);
                                                                                                                                                   }
                                                                                                                                                   else
                                                                                                                                                   {
                                                                                                                                                      §§goto(addr693);
                                                                                                                                                   }
                                                                                                                                                }
                                                                                                                                                else
                                                                                                                                                {
                                                                                                                                                   §§goto(addr685);
                                                                                                                                                }
                                                                                                                                                §§goto(addr1125);
                                                                                                                                             }
                                                                                                                                          }
                                                                                                                                          else
                                                                                                                                          {
                                                                                                                                             §§goto(addr674);
                                                                                                                                          }
                                                                                                                                          §§goto(addr1125);
                                                                                                                                       }
                                                                                                                                    }
                                                                                                                                    else
                                                                                                                                    {
                                                                                                                                       §§goto(addr666);
                                                                                                                                    }
                                                                                                                                    §§goto(addr1125);
                                                                                                                                 }
                                                                                                                              }
                                                                                                                           }
                                                                                                                           §§goto(addr1045);
                                                                                                                        }
                                                                                                                        §§goto(addr1043);
                                                                                                                     }
                                                                                                                     §§goto(addr878);
                                                                                                                  }
                                                                                                                  §§goto(addr1041);
                                                                                                               }
                                                                                                               §§goto(addr862);
                                                                                                            }
                                                                                                            §§goto(addr854);
                                                                                                         }
                                                                                                         §§goto(addr1039);
                                                                                                      }
                                                                                                      §§goto(addr1163);
                                                                                                   }
                                                                                                   §§goto(addr990);
                                                                                                }
                                                                                                §§goto(addr1154);
                                                                                             }
                                                                                             §§goto(addr1153);
                                                                                          }
                                                                                          §§goto(addr981);
                                                                                       }
                                                                                       §§goto(addr1151);
                                                                                    }
                                                                                    §§goto(addr975);
                                                                                 }
                                                                                 §§goto(addr967);
                                                                              }
                                                                              §§goto(addr1149);
                                                                           }
                                                                           §§goto(addr1114);
                                                                        }
                                                                        §§goto(addr1032);
                                                                     }
                                                                     §§goto(addr943);
                                                                  }
                                                                  §§goto(addr1030);
                                                               }
                                                               §§goto(addr1029);
                                                            }
                                                            §§goto(addr924);
                                                         }
                                                         §§goto(addr1027);
                                                      }
                                                      §§goto(addr1026);
                                                   }
                                                   §§goto(addr1024);
                                                }
                                                §§goto(addr1147);
                                             }
                                             else
                                             {
                                                §§goto(addr663);
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr655);
                                          }
                                          §§goto(addr1114);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr649);
                                    }
                                    §§goto(addr1114);
                                 }
                                 else
                                 {
                                    §§goto(addr646);
                                 }
                              }
                              §§goto(addr1114);
                           }
                        }
                        else
                        {
                           §§goto(addr631);
                        }
                        §§goto(addr1114);
                     }
                     §§goto(addr147);
                  }
                  else
                  {
                     this.bufftokenGroup.toolTip = LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.bufftoken.userhasntbutlocked");
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr103);
                     }
                  }
                  §§goto(addr1035);
               }
            }
            if(§§pop())
            {
               if(_loc2_)
               {
                  §§goto(addr627);
               }
               §§goto(addr769);
            }
            else
            {
               §§push(this.lockIconBuffToken);
            }
            §§goto(addr1024);
         }
         §§push(this.tokenBuff);
         if(_loc2_ || _loc2_)
         {
            §§push(this.tokenBuff);
            if(!(_loc3_ && _loc2_))
            {
               §§push(true);
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     _loc1_ = §§pop();
                     if(_loc2_ || _loc1_)
                     {
                        §§pop().includeInLayout = §§pop();
                        if(_loc2_)
                        {
                           §§push(_loc1_);
                           if(_loc2_)
                           {
                              if(_loc2_)
                              {
                                 §§pop().visible = §§pop();
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§push(this.lockBackgroundBuff);
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       §§push(this.lockBackgroundBuff);
                                       if(_loc2_ || Boolean(this))
                                       {
                                          §§push(false);
                                          if(!_loc3_)
                                          {
                                             §§push(§§pop());
                                             if(_loc2_ || _loc1_)
                                             {
                                                _loc1_ = §§pop();
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   §§pop().includeInLayout = §§pop();
                                                   if(!(_loc3_ && _loc1_))
                                                   {
                                                      §§push(_loc1_);
                                                      if(!_loc3_)
                                                      {
                                                         if(!(_loc3_ && _loc3_))
                                                         {
                                                            §§pop().visible = §§pop();
                                                            if(_loc2_)
                                                            {
                                                               this.buffLockGroup.mouseChildren = _loc1_ = false;
                                                               this.buffLockGroup.mouseEnabled = _loc1_;
                                                               if(_loc2_)
                                                               {
                                                                  §§goto(addr295);
                                                               }
                                                               §§goto(addr1138);
                                                            }
                                                            §§goto(addr828);
                                                         }
                                                         §§goto(addr820);
                                                      }
                                                      §§goto(addr1080);
                                                   }
                                                   §§goto(addr1079);
                                                }
                                                §§goto(addr801);
                                             }
                                             §§goto(addr1077);
                                          }
                                          §§goto(addr1076);
                                       }
                                       §§goto(addr1075);
                                    }
                                    §§goto(addr769);
                                 }
                                 §§goto(addr590);
                              }
                           }
                        }
                        §§goto(addr1060);
                     }
                     §§goto(addr737);
                  }
                  §§goto(addr729);
               }
            }
         }
         §§goto(addr1060);
      }
      
      private function spinWheelMainCompleted() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(this._rewardIndexes.length == 0)
            {
               if(_loc2_ || _loc2_)
               {
                  if(this._playJackpotAnimation)
                  {
                     if(!(_loc1_ && Boolean(this)))
                     {
                        this._playJackpotAnimation = false;
                        if(_loc2_ || Boolean(this))
                        {
                           this.playJackpotAnimation();
                           if(_loc1_)
                           {
                           }
                        }
                     }
                  }
                  else
                  {
                     §§push(this.actionButton);
                     if(_loc2_ || _loc1_)
                     {
                        §§pop().enabled = true;
                        if(_loc2_ || _loc1_)
                        {
                           §§push(this.actionButton);
                           if(_loc2_ || Boolean(this))
                           {
                           }
                           addr119:
                           §§pop().toolTip = LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.actionbutton.collect");
                           if(_loc1_ && _loc2_)
                           {
                           }
                        }
                     }
                     §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.button.collectReward"));
                     if(!(_loc1_ && _loc1_))
                     {
                        §§pop().label = §§pop();
                        if(_loc2_ || _loc1_)
                        {
                        }
                        addr145:
                        this._isRewardAvailable = true;
                        if(!(_loc1_ && _loc1_))
                        {
                           addr155:
                           dispatchEvent(new Event(PLAY_REWARD_SOUND));
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     §§goto(addr119);
                  }
               }
               addr129:
               this.actionButton.styleName = "confirm";
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr145);
               }
               §§goto(addr155);
            }
            else
            {
               TweenMax.delayedCall(1,this.playRespinAnimation);
            }
            return;
         }
         §§push(this.actionButton);
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr119);
         }
         §§goto(addr129);
      }
      
      private function reSpinWheelMainCompleted() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this.actionButton);
            if(!_loc2_)
            {
               §§pop().enabled = true;
               if(!_loc2_)
               {
                  §§push(this.actionButton);
                  if(_loc1_)
                  {
                     §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.button.collectReward"));
                     if(!(_loc2_ && _loc2_))
                     {
                        §§pop().label = §§pop();
                        if(_loc2_ && _loc1_)
                        {
                        }
                        this.actionButton.styleName = "confirm";
                        §§goto(addr69);
                     }
                     addr66:
                     §§pop().toolTip = §§pop();
                     if(!_loc2_)
                     {
                        §§goto(addr69);
                     }
                  }
               }
               this._isRewardAvailable = true;
               if(_loc1_ || _loc2_)
               {
                  dispatchEvent(new Event(PLAY_REWARD_SOUND));
               }
               addr69:
               §§goto(addr71);
            }
            addr62:
            §§goto(addr66);
            §§push(LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.actionbutton.collect"));
         }
         §§push(this.actionButton);
         if(_loc1_)
         {
            §§goto(addr62);
         }
         addr71:
         if(_loc1_ || _loc2_)
         {
         }
      }
      
      private function playJackpotAnimation() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._mainAnimationHelper.playJackpotAnimation(this.spinWheelMainCompleted);
         }
      }
      
      private function playRespinAnimation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this._respinTriggered = true;
            if(_loc1_ || _loc2_)
            {
               this._mainAnimationHelper.spinWheel(this.reSpinWheelMainCompleted);
               if(_loc1_)
               {
                  §§push(this.actionButton);
                  if(_loc1_)
                  {
                     §§pop().enabled = true;
                     if(!_loc2_)
                     {
                        §§push(this.actionButton);
                        if(_loc1_ || _loc1_)
                        {
                           §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.button.stop"));
                           if(_loc1_)
                           {
                              §§pop().label = §§pop();
                              if(_loc1_)
                              {
                              }
                           }
                           §§goto(addr83);
                        }
                     }
                  }
                  addr79:
                  addr83:
                  §§pop().toolTip = §§pop();
                  if(_loc1_ || _loc2_)
                  {
                  }
                  return;
                  §§push(LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.actionbutton.stop"));
               }
               §§goto(addr79);
               §§push(this.actionButton);
            }
         }
         TweenMax.delayedCall(3,this._mainAnimationHelper.stopWheelOnIndex,[this._rewardIndexes.pop()]);
         §§goto(addr83);
      }
      
      private function actionButton_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            addr37:
            §§push(this._isRewardAvailable);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr124:
                  addr126:
                  if(this._hasBuffToken)
                  {
                     if(_loc3_ || _loc2_)
                     {
                        this._buffAnimationHelper.spinWheel(null);
                        if(!_loc3_)
                        {
                           addr240:
                           §§push(this.actionButton);
                           if(!_loc2_)
                           {
                              addr248:
                              §§pop().toolTip = LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.actionbutton.spinit");
                              addr244:
                              if(_loc3_ || Boolean(param1))
                              {
                                 addr256:
                                 §§push(this.actionButton);
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§pop().styleName = null;
                                    if(_loc2_ && _loc2_)
                                    {
                                    }
                                 }
                              }
                              this.setWheelStates();
                              if(_loc3_ || _loc2_)
                              {
                              }
                           }
                           §§pop().enabled = false;
                        }
                        §§goto(addr294);
                     }
                  }
                  addr208:
                  addr294:
                  return;
                  addr147:
               }
               else
               {
                  dispatchEvent(new Event(COLLECT_REWARDS,true));
                  if(_loc3_)
                  {
                     addr217:
                     this._isRewardAvailable = false;
                     if(_loc3_)
                     {
                        addr222:
                        §§push(this.actionButton);
                        if(_loc3_ || Boolean(this))
                        {
                           addr231:
                           §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.button.spin"));
                           if(_loc3_)
                           {
                              addr237:
                              §§pop().label = §§pop();
                              if(_loc3_)
                              {
                              }
                              §§goto(addr294);
                           }
                           §§goto(addr248);
                        }
                        §§goto(addr244);
                     }
                     §§goto(addr240);
                  }
               }
               §§goto(addr240);
               §§push(this.actionButton);
            }
            if(!§§pop())
            {
               if(!_loc2_)
               {
                  dispatchEvent(new Event(SPIN_WHEEL,true));
                  if(!_loc2_)
                  {
                     §§push(this.actionButton);
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(false);
                        if(_loc3_)
                        {
                           §§pop().enabled = §§pop();
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(this.actionButton);
                              if(_loc3_)
                              {
                                 §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.button.stop"));
                                 if(!(_loc2_ && Boolean(param1)))
                                 {
                                    §§pop().label = §§pop();
                                    if(!(_loc2_ && Boolean(param1)))
                                    {
                                       §§push(this.actionButton);
                                       if(_loc2_)
                                       {
                                       }
                                       §§goto(addr240);
                                    }
                                 }
                                 §§goto(addr248);
                              }
                           }
                           addr176:
                           §§push(this.actionButton);
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push(LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.actionbutton.stop"));
                              if(_loc3_ || Boolean(this))
                              {
                                 addr196:
                                 §§pop().toolTip = §§pop();
                                 if(!(_loc2_ && _loc3_))
                                 {
                                    addr204:
                                    this.finishOffWheelSpin();
                                    if(_loc3_)
                                    {
                                       §§goto(addr208);
                                    }
                                    §§goto(addr294);
                                 }
                                 §§goto(addr256);
                              }
                           }
                           else
                           {
                              §§goto(addr231);
                           }
                           §§goto(addr248);
                        }
                        §§goto(addr240);
                     }
                     §§push(LocaUtils.getString("rcl.tooltips.citywheel","rcl.tooltips.citywheel.actionbutton.stop"));
                     if(!_loc2_)
                     {
                        §§pop().toolTip = §§pop();
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                        §§goto(addr208);
                     }
                     §§goto(addr237);
                  }
                  else
                  {
                     §§goto(addr217);
                  }
               }
               this._rewardIndexes = new Vector.<int>();
               if(!_loc2_)
               {
                  this._mainAnimationHelper.spinWheel(this.spinWheelMainCompleted);
                  if(_loc3_)
                  {
                     §§goto(addr124);
                  }
                  else
                  {
                     addr163:
                     §§push(this.actionButton);
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr248);
               }
               §§goto(addr147);
            }
            else
            {
               §§push(this.actionButton);
               if(!_loc2_)
               {
                  §§push(false);
                  if(_loc3_)
                  {
                     §§pop().enabled = §§pop();
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr163);
                     }
                     §§goto(addr204);
                  }
                  §§goto(addr240);
               }
            }
            §§push(LocaUtils.getString("rcl.booklayer.cityWheel","rcl.booklayer.cityWheel.button.stop"));
            if(_loc3_)
            {
               §§pop().label = §§pop();
               if(_loc3_)
               {
                  §§goto(addr176);
               }
               else
               {
                  §§goto(addr222);
               }
            }
            §§goto(addr196);
         }
         §§push(this.isWheelMainSpinning);
         if(_loc3_)
         {
            §§goto(addr37);
         }
         §§goto(addr126);
      }
      
      private function tokenMain_rollOverHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            this.plusMain.scaleX = this.plusMain.scaleY = 1.05;
         }
      }
      
      private function tokenMain_rollOutHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            this.plusMain.scaleX = this.plusMain.scaleY = 1;
         }
      }
      
      private function tokenBuff_rollOverHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this.plusBuff.scaleX = this.plusBuff.scaleY = 1.05;
         }
      }
      
      private function tokenBuff_rollOutHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            this.plusBuff.scaleX = this.plusBuff.scaleY = 1;
         }
      }
      
      private function buyTokensHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            §§push(this.plusMain);
            if(!(_loc2_ && _loc3_))
            {
               §§push(Boolean(§§pop().includeInLayout));
               if(!(_loc2_ && _loc2_))
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr69:
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        dispatchEvent(new Event(BUY_SPIN_TOKEN));
                     }
                  }
               }
               §§pop();
               if(!(_loc2_ && Boolean(param1)))
               {
                  §§push(this.plusMain);
               }
            }
            §§goto(addr69);
            §§push(Boolean(§§pop().visible));
         }
      }
      
      private function buyBuffsHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            §§push(this.plusBuff);
            if(_loc3_ || _loc3_)
            {
               §§push(Boolean(§§pop().includeInLayout));
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§pop();
                        §§goto(addr67);
                     }
                  }
               }
               §§goto(addr59);
            }
            addr59:
            if(§§pop())
            {
               if(_loc3_)
               {
               }
            }
            addr67:
            if(!_loc2_)
            {
               §§push(this.plusBuff);
            }
            return;
            §§push(Boolean(§§pop().visible));
         }
         dispatchEvent(new Event(BUY_BUFF_TOKEN));
         §§goto(addr67);
      }
      
      public function set data(param1:CityWheelTabVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            §§push(this.isWheelMainSpinning);
            if(_loc2_)
            {
               §§push(§§pop());
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!§§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§pop();
                        if(_loc2_ || Boolean(param1))
                        {
                        }
                        §§goto(addr104);
                     }
                     §§goto(addr96);
                  }
               }
               addr60:
               §§push(§§pop());
               if(_loc3_ && Boolean(param1))
               {
               }
               §§goto(addr96);
            }
            if(§§pop())
            {
               if(!(_loc3_ && _loc3_))
               {
                  return;
               }
            }
            addr96:
            if(!§§pop())
            {
               if(_loc2_)
               {
                  this._dataDirty = true;
                  if(!_loc3_)
                  {
                     §§goto(addr104);
                  }
               }
            }
            addr104:
            this._data = param1;
            if(_loc2_ || Boolean(param1))
            {
               invalidateProperties();
            }
            return;
            §§push(RandomUtilities.isEqual(this._data,param1));
         }
         §§push(this.isWheelBuffSpinning);
         if(_loc2_)
         {
            §§goto(addr60);
         }
         §§goto(addr96);
      }
      
      public function get isWheelMainSpinning() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._mainAnimationHelper);
            if(_loc2_ || _loc2_)
            {
               if(§§pop())
               {
                  §§goto(addr47);
               }
            }
            §§push(§§pop().isWheelSpinning);
            if(!(_loc1_ && Boolean(this)))
            {
               return §§pop();
            }
            §§goto(addr47);
         }
         addr47:
         if(!_loc1_)
         {
            §§push(this._mainAnimationHelper);
         }
         false;
         return §§pop();
      }
      
      public function get isWheelBuffSpinning() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._buffAnimationHelper);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  §§goto(addr46);
               }
            }
            §§push(§§pop().isWheelSpinning);
            if(_loc1_ || _loc1_)
            {
               return §§pop();
            }
            §§goto(addr46);
         }
         addr46:
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._buffAnimationHelper);
         }
         false;
         return §§pop();
      }
      
      public function setDrawnRewardsAndBuff(param1:Vector.<CityWheelRewardDTO>, param2:ConfigCityWheelBuffDTO) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this._respinTriggered = false;
            if(!_loc4_)
            {
               this._drawnRewards = param1;
               if(!_loc4_)
               {
                  this._drawnBuff = param2;
                  if(_loc3_)
                  {
                     if(this.isWheelMainSpinning)
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr70);
            }
            §§goto(addr66);
         }
         TweenMax.delayedCall(2,this.finishOffWheelSpin);
         if(_loc3_ || Boolean(this))
         {
            addr66:
            this.actionButton.enabled = true;
            §§goto(addr70);
         }
         addr70:
      }
      
      private function finishOffWheelSpin() : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc1_:* = 0;
         var _loc3_:ConfigCityWheelBuffDTO = null;
         var _loc4_:CityWheelRewardDTO = null;
         var _loc5_:CityWheelRewardVo = null;
         if(_loc11_)
         {
            §§push(this._respinTriggered);
            if(_loc11_ || Boolean(_loc3_))
            {
               if(§§pop())
               {
                  if(!(_loc10_ && Boolean(this)))
                  {
                     return;
                  }
               }
               else
               {
                  addr79:
                  §§push(this._mainAnimationHelper.isWheelStopping);
                  if(!_loc10_)
                  {
                     §§push(§§pop());
                     if(_loc11_)
                     {
                        §§push(§§pop());
                        if(_loc11_ || Boolean(_loc3_))
                        {
                           if(!§§pop())
                           {
                              if(_loc10_)
                              {
                              }
                              addr109:
                              if(§§pop())
                              {
                                 if(_loc10_ && _loc2_)
                                 {
                                 }
                              }
                           }
                        }
                        addr88:
                        if(!§§pop())
                        {
                           if(!(_loc10_ && Boolean(_loc1_)))
                           {
                              addr96:
                              §§pop();
                              if(_loc11_ || Boolean(_loc1_))
                              {
                                 §§push(this._rewardIndexes.length > 0);
                              }
                           }
                        }
                        §§goto(addr109);
                     }
                     addr87:
                     §§goto(addr88);
                     §§push(§§pop());
                  }
                  §§push(§§pop());
                  if(_loc11_ || Boolean(_loc1_))
                  {
                     §§goto(addr87);
                  }
                  §§goto(addr109);
               }
               §§goto(addr117);
            }
            §§pop();
            if(_loc11_ || _loc2_)
            {
               §§push(this._buffAnimationHelper.isWheelStopping);
               if(!_loc10_)
               {
                  §§goto(addr79);
               }
               §§goto(addr96);
            }
            addr117:
            return;
         }
         TweenMax.killDelayedCallsTo(this.finishOffWheelSpin);
         var _loc2_:* = 0;
         if(_loc11_)
         {
            if(this._buffAnimationHelper.isWheelSpinning)
            {
               if(_loc10_ && Boolean(_loc2_))
               {
               }
               addr143:
            }
            addr196:
            var _loc6_:int = 0;
            if(!(_loc10_ && Boolean(this)))
            {
               var _loc7_:* = this._drawnRewards;
               loop0:
               while(true)
               {
                  §§push(§§hasnext(_loc7_,_loc6_));
                  addr339:
                  while(true)
                  {
                     if(!§§pop())
                     {
                        break loop0;
                     }
                     _loc4_ = §§nextvalue(_loc6_,_loc7_);
                     if(_loc4_.rewardType != ServerTagConstants.BUFF_HARVEST)
                     {
                        for each(_loc5_ in this._data.rewardData)
                        {
                           §§push(_loc5_.rewardConfigId == _loc4_.configId);
                           if(_loc11_ || Boolean(_loc2_))
                           {
                              §§push(§§pop());
                              if(_loc11_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc10_ && Boolean(this))
                                    {
                                    }
                                    addr309:
                                    if(§§pop())
                                    {
                                       if(_loc11_ || Boolean(_loc2_))
                                       {
                                          this._rewardIndexes.push(_loc2_);
                                          if(!(_loc10_ && Boolean(_loc2_)))
                                          {
                                             addr328:
                                             _loc2_ = 0;
                                             if(_loc11_)
                                             {
                                                break;
                                             }
                                          }
                                       }
                                    }
                                    else
                                    {
                                       _loc2_++;
                                    }
                                    continue;
                                 }
                                 addr292:
                                 §§push(§§pop());
                              }
                              if(§§pop())
                              {
                                 if(_loc11_ || Boolean(_loc2_))
                                 {
                                    §§pop();
                                    if(!_loc10_)
                                    {
                                       addr306:
                                       §§push(_loc5_.rewardType == _loc4_.rewardType);
                                    }
                                    §§goto(addr328);
                                 }
                              }
                              §§goto(addr309);
                           }
                           §§pop();
                           if(_loc10_ && Boolean(_loc2_))
                           {
                              continue;
                           }
                           §§push(_loc5_.outputType);
                           if(_loc11_ || Boolean(this))
                           {
                              §§push(§§pop() == _loc4_.type);
                              if(_loc11_ || Boolean(this))
                              {
                                 §§goto(addr292);
                              }
                              §§goto(addr309);
                           }
                           §§goto(addr306);
                        }
                     }
                     continue loop0;
                  }
               }
               addr340:
            }
            if(!_loc10_)
            {
               if(this._rewardIndexes.length == 0)
               {
                  if(_loc11_)
                  {
                     this.spinWheelMainCompleted();
                     if(!(_loc10_ && Boolean(_loc3_)))
                     {
                        throw new RamaCityError("The reward id could not be found");
                     }
                     addr496:
                  }
                  §§goto(addr517);
               }
               else
               {
                  §§push(this._drawnBuff);
                  if(_loc11_)
                  {
                     §§push(§§pop());
                     if(!_loc10_)
                     {
                        §§push(§§pop());
                        if(!_loc10_)
                        {
                           if(§§pop())
                           {
                              if(_loc11_ || Boolean(_loc1_))
                              {
                                 §§pop();
                                 if(!(_loc10_ && Boolean(this)))
                                 {
                                    §§push(this.isWheelBuffSpinning);
                                    if(!(_loc10_ && Boolean(_loc3_)))
                                    {
                                       §§push(§§pop());
                                       if(_loc11_)
                                       {
                                       }
                                       addr436:
                                       if(§§pop())
                                       {
                                          if(_loc11_ || Boolean(_loc1_))
                                          {
                                          }
                                       }
                                    }
                                    addr433:
                                    §§push(§§pop());
                                    if(!_loc10_)
                                    {
                                       §§goto(addr436);
                                    }
                                 }
                                 §§goto(addr475);
                              }
                              §§goto(addr415);
                           }
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc11_)
                           {
                              addr415:
                              §§pop();
                              if(_loc11_ || Boolean(this))
                              {
                                 §§push(this._drawnBuff);
                              }
                              §§goto(addr475);
                           }
                        }
                        §§goto(addr436);
                     }
                     §§goto(addr456);
                  }
                  §§push(§§pop().isJackpot);
                  if(!(_loc10_ && Boolean(this)))
                  {
                     §§goto(addr433);
                  }
                  §§goto(addr436);
               }
               return;
               §§push(this.isWheelBuffSpinning);
            }
            this._playJackpotAnimation = true;
            if(_loc11_ || Boolean(this))
            {
               §§goto(addr454);
            }
            §§goto(addr496);
         }
         if(this._drawnBuff == null)
         {
            §§goto(addr143);
         }
         else
         {
            _loc6_ = 0;
            _loc7_ = this._data.buffData;
            while(true)
            {
               §§push(§§hasnext(_loc7_,_loc6_));
               if(_loc11_)
               {
                  if(!§§pop())
                  {
                     if(_loc10_)
                     {
                     }
                     §§goto(addr340);
                  }
                  else
                  {
                     _loc3_ = §§nextvalue(_loc6_,_loc7_);
                     if(!_loc10_)
                     {
                        if(_loc3_.id != this._drawnBuff.id)
                        {
                           _loc2_++;
                           continue;
                        }
                        if(_loc10_)
                        {
                           continue;
                        }
                        §§push(_loc2_);
                        if(_loc11_)
                        {
                           §§push(§§pop());
                           if(_loc11_)
                           {
                              _loc1_ = §§pop();
                              if(_loc10_)
                              {
                              }
                              addr186:
                           }
                        }
                        addr178:
                        _loc2_ = §§pop();
                        if(!(_loc11_ || Boolean(_loc1_)))
                        {
                           continue;
                        }
                        §§goto(addr186);
                     }
                     §§goto(addr178);
                     §§push(0);
                  }
               }
               break;
            }
            §§goto(addr339);
         }
      }
      
      private function removedFromStageHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            TweenMax.killDelayedCallsTo(this.setTimer);
            if(!_loc2_)
            {
               this._disposing = true;
            }
         }
      }
      
      private function lockGroupRollOverHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(param1.target is UIComponent)
            {
            }
            §§goto(addr155);
         }
         var _loc2_:* = (param1.target as UIComponent).id;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§push("buffLockGroup");
            if(_loc4_ || Boolean(this))
            {
               if(§§pop() === _loc2_)
               {
                  if(!_loc3_)
                  {
                     §§push(0);
                     if(_loc3_ && Boolean(param1))
                     {
                        addr148:
                     }
                  }
                  §§goto(addr153);
               }
               else
               {
                  §§push("spinLockGroup");
               }
            }
            if(§§pop() !== _loc2_)
            {
               §§push(2);
            }
            §§goto(addr153);
         }
         §§push(1);
         if(!_loc3_)
         {
            §§goto(addr148);
         }
         addr153:
         switch(§§pop())
         {
            case 0:
               §§push(this._hasBuffToken);
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  if(!§§pop())
                  {
                     dispatchEvent(new Event(SHOW_INFOLAYER_NO_BUFF));
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                     break;
                  }
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(this._hasSpinToken);
                     if(!_loc4_)
                     {
                        addr88:
                        if(!§§pop())
                        {
                           if(!_loc3_)
                           {
                              dispatchEvent(new Event(SHOW_INFOLAYER_NO_SPIN));
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        break;
                     }
                  }
                  addr64:
                  addr84:
                  break;
               }
               if(!§§pop())
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     dispatchEvent(new Event(SHOW_INFOLAYER_BUFF_LOCKED));
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
               §§goto(addr64);
            case 1:
               §§goto(addr88);
               §§push(this._hasSpinToken);
         }
         addr155:
      }
      
      private function lockGroupRollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            dispatchEvent(new Event(HIDE_INFOLAYER));
         }
      }
      
      private function _CityWheelTab_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
            }
            _loc1_.mxmlContent = [this._CityWheelTab_Group2_c(),this._CityWheelTab_HGroup4_c(),this._CityWheelTab_Group4_c(),this._CityWheelTab_Group15_c()];
            §§goto(addr76);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "top";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.gap = 3;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr76);
                  }
                  §§goto(addr106);
               }
            }
            §§goto(addr96);
         }
         addr76:
         if(!_loc3_)
         {
            addr96:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr106:
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr54);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_)
         {
            §§goto(addr54);
         }
         addr54:
         _loc1_.mxmlContent = [this._CityWheelTab_HGroup1_c(),this._CityWheelTab_Group3_c(),this._CityWheelTab_HGroup2_c(),this._CityWheelTab_HGroup3_c()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr75);
         }
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _CityWheelTab_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr89);
               }
               §§goto(addr86);
            }
            §§goto(addr76);
         }
         _loc1_.height = 30;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._CityWheelTab_BlueBarComponent1_c()];
            if(_loc3_ || _loc2_)
            {
               addr76:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     addr86:
                     _loc1_.document = this;
                     §§goto(addr89);
                  }
               }
               §§goto(addr89);
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr86);
      }
      
      private function _CityWheelTab_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               _loc1_.width = 574;
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.width = 574;
            if(_loc2_)
            {
            }
            §§goto(addr50);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib1_c()];
            if(_loc3_)
            {
            }
            §§goto(addr60);
         }
         addr50:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               addr60:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.height = 50;
            if(_loc3_)
            {
               _loc1_.width = 50;
               if(_loc3_)
               {
                  _loc1_.left = 50;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.dynaLibName = "gui_popups_citywheel";
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.dynaBmpSourceName = "headline_icon";
                        if(_loc2_)
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr82);
                  }
               }
            }
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _CityWheelTab_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!_loc2_)
                  {
                     _loc1_.height = 30;
                     if(_loc3_)
                     {
                     }
                     addr69:
                     _loc1_.mxmlContent = [this._CityWheelTab_LocaLabel1_i()];
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr81);
         }
         _loc1_.paddingTop = 2;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         addr81:
         _loc1_.document = this;
         addr84:
         return _loc1_;
      }
      
      private function _CityWheelTab_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.styleName = "StatusBarStyle";
            if(_loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_)
               {
               }
               addr78:
               BindingManager.executeBindings(this,"headerTextLabel",this.headerTextLabel);
               §§goto(addr84);
            }
            _loc1_.maxWidth = 356;
            if(!_loc3_)
            {
               _loc1_.id = "headerTextLabel";
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               addr84:
               return _loc1_;
            }
            addr73:
            this.headerTextLabel = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr73);
         }
         §§goto(addr78);
      }
      
      private function _CityWheelTab_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 17;
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
                  _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib2_c(),this._CityWheelTab_SlimProgressBarTimer1_i()];
                  addr61:
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.top = 32;
                  if(!_loc3_)
                  {
                     §§goto(addr61);
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "layer_clock_mini_icon";
               if(_loc2_)
               {
                  _loc1_.width = 18;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            _loc1_.height = 17;
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_SlimProgressBarTimer1_i() : SlimProgressBarTimer
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SlimProgressBarTimer = new SlimProgressBarTimer();
         if(!_loc2_)
         {
            _loc1_.progressBarTint = 10739019;
            if(_loc3_)
            {
            }
            addr84:
            BindingManager.executeBindings(this,"eventTimer",this.eventTimer);
            §§goto(addr90);
         }
         _loc1_.revertProgress = true;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 330;
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "eventTimer";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  addr79:
                  this.eventTimer = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               addr90:
               return _loc1_;
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr79);
         }
         §§goto(addr84);
      }
      
      private function _CityWheelTab_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 28;
               if(_loc3_ && Boolean(this))
               {
               }
               addr63:
               _loc1_.mxmlContent = [this._CityWheelTab_LocaLabel2_i()];
               if(!_loc3_)
               {
                  addr70:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr83);
               }
            }
            _loc1_.document = this;
            addr83:
            return _loc1_;
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc3_)
            {
               §§goto(addr63);
            }
         }
         §§goto(addr70);
      }
      
      private function _CityWheelTab_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.maxDisplayedLines = 2;
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.styleName = "flavorText";
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 85;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "flavourLabel";
               if(_loc2_)
               {
                  addr61:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr73:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr94);
                     }
                  }
                  this.flavourLabel = _loc1_;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
                  }
                  addr94:
                  return _loc1_;
               }
               §§goto(addr73);
            }
         }
         §§goto(addr73);
      }
      
      private function _CityWheelTab_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._CityWheelTab_Group5_c(),this._CityWheelTab_Group8_c(),this._CityWheelTab_Group11_c()];
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr68:
         return _loc1_;
      }
      
      private function _CityWheelTab_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.top = 10;
            if(_loc3_)
            {
               _loc1_.left = -32;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib3_c(),this._CityWheelTab_Group6_i(),this._CityWheelTab_Group7_c()];
                  if(_loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         _loc1_.document = this;
         addr63:
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc3_)
            {
            }
            §§goto(addr44);
         }
         _loc1_.dynaBmpSourceName = "background_main";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr44:
         return _loc1_;
      }
      
      private function _CityWheelTab_Group6_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.left = 5;
            if(!_loc3_)
            {
               _loc1_.top = 26;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.width = 69;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.height = 69;
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib4_i(),this._CityWheelTab_BriskImageDynaLib5_i(),this._CityWheelTab_BriskImageDynaLib6_i(),this._CityWheelTab_BriskImageDynaLib7_i()];
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.addEventListener("rollOver",this.__tokenGroup_rollOver);
                     if(_loc2_)
                     {
                        _loc1_.addEventListener("rollOut",this.__tokenGroup_rollOut);
                        if(_loc2_)
                        {
                           _loc1_.addEventListener("click",this.__tokenGroup_click);
                           if(!(_loc3_ && _loc2_))
                           {
                              _loc1_.id = "tokenGroup";
                              if(_loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr132);
               }
            }
            §§goto(addr122);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr122:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr127:
                  this.tokenGroup = _loc1_;
                  if(_loc2_)
                  {
                     §§goto(addr132);
                  }
               }
               addr132:
               BindingManager.executeBindings(this,"tokenGroup",this.tokenGroup);
               return _loc1_;
            }
         }
         §§goto(addr127);
      }
      
      private function _CityWheelTab_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "token_background";
               if(_loc2_)
               {
               }
               addr63:
               this.tokenMain = _loc1_;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr73:
                  BindingManager.executeBindings(this,"tokenMain",this.tokenMain);
               }
            }
            _loc1_.id = "tokenMain";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr73);
               }
            }
            §§goto(addr63);
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "token_background_locked";
               if(_loc2_)
               {
               }
               §§goto(addr98);
            }
            _loc1_.visible = false;
            if(_loc2_)
            {
               _loc1_.includeInLayout = false;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "tokenMainDeactivated";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr98);
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc3_))
         {
            addr88:
            this.tokenMainDeactivated = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr98);
         }
         addr98:
         BindingManager.executeBindings(this,"tokenMainDeactivated",this.tokenMainDeactivated);
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr40);
         }
         _loc1_.dynaBmpSourceName = "token_icon_spin";
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr40);
         }
         addr40:
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "tokenIconMain";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
               }
            }
            this.tokenIconMain = _loc1_;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr115);
         }
         BindingManager.executeBindings(this,"tokenIconMain",this.tokenIconMain);
         addr115:
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.left = 48;
            if(_loc3_)
            {
               _loc1_.top = -1;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.dynaLibName = "gui_main_hud";
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr67:
                  _loc1_.id = "plusMain";
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               _loc1_.dynaBmpSourceName = "ui_mainbar_icon_add";
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr67);
               }
               §§goto(addr104);
            }
            addr87:
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr104);
            }
            §§goto(addr114);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr87);
            }
            §§goto(addr104);
         }
         addr104:
         this.plusMain = _loc1_;
         if(_loc3_ || _loc2_)
         {
            addr114:
            BindingManager.executeBindings(this,"plusMain",this.plusMain);
         }
         return _loc1_;
      }
      
      public function __tokenGroup_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.tokenMain_rollOverHandler(param1);
         }
      }
      
      public function __tokenGroup_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.tokenMain_rollOutHandler(param1);
         }
      }
      
      public function __tokenGroup_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.buyTokensHandler(param1);
         }
      }
      
      private function _CityWheelTab_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.top = 16;
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.left = 100;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib8_i(),this._CityWheelTab_WheelComponent1_i(),this._CityWheelTab_BriskImageDynaLib9_c(),this._CityWheelTab_LocaLabel3_i(),this._CityWheelTab_UiInfolayerAlignmentLine1_i()];
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr74);
                  }
               }
            }
         }
         addr74:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "colorbackground_main";
               if(!_loc2_)
               {
                  _loc1_.id = "colorBackgroundMain";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        addr69:
                        BindingManager.executeBindings(this,"colorBackgroundMain",this.colorBackgroundMain);
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr69);
               }
            }
            this.colorBackgroundMain = _loc1_;
            if(_loc3_)
            {
               §§goto(addr69);
            }
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_WheelComponent1_i() : WheelComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:WheelComponent = new WheelComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 520;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.height = 95;
               if(_loc2_)
               {
                  _loc1_.elementWidth = 130;
                  if(!_loc3_)
                  {
                     _loc1_.itemRenderer = this._CityWheelTab_ClassFactory1_c();
                     if(_loc2_)
                     {
                        _loc1_.id = "wheelMain";
                        if(!(_loc3_ && _loc2_))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_ || _loc3_)
                              {
                              }
                           }
                        }
                     }
                  }
                  addr94:
                  this.wheelMain = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               _loc1_.document = this;
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr94);
               }
            }
            BindingManager.executeBindings(this,"wheelMain",this.wheelMain);
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_ || _loc3_)
         {
            _loc1_.generator = CityWheelRewardItemRenderer;
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "shadow_main";
               if(_loc2_)
               {
               }
               §§goto(addr77);
            }
            §§goto(addr59);
         }
         _loc1_.top = -1;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr59);
         }
         addr59:
         _loc1_.mouseEnabled = false;
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _CityWheelTab_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.styleName = "flavorText";
               if(_loc2_)
               {
                  _loc1_.maxWidth = 180;
                  if(_loc2_)
                  {
                     _loc1_.width = 180;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     addr104:
                     this.wheelStateMainLabel = _loc1_;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr120);
               }
               §§goto(addr114);
            }
            _loc1_.left = 10;
            if(_loc2_)
            {
               _loc1_.top = -9;
               if(_loc2_)
               {
               }
            }
            addr87:
            _loc1_.document = this;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr104);
            }
            §§goto(addr114);
         }
         _loc1_.setStyle("textAlign","left");
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "wheelStateMainLabel";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  addr114:
                  BindingManager.executeBindings(this,"wheelStateMainLabel",this.wheelStateMainLabel);
                  addr120:
                  return _loc1_;
               }
            }
            §§goto(addr87);
         }
         §§goto(addr104);
      }
      
      private function _CityWheelTab_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!_loc3_)
         {
            _loc1_.left = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.top = 70;
               if(_loc2_)
               {
                  _loc1_.right = 0;
                  if(!_loc3_)
                  {
                     _loc1_.lineId = 0;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr61:
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           addr78:
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     this.uiInfolayerAlignmentLine = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.id = "uiInfolayerAlignmentLine";
                  if(_loc2_)
                  {
                     §§goto(addr61);
                  }
                  §§goto(addr78);
               }
            }
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_Group8_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 133;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.left = -32;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr75:
               _loc1_.document = this;
            }
            §§goto(addr78);
         }
         _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib10_c(),this._CityWheelTab_Group9_i(),this._CityWheelTab_Group10_c()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            addr78:
            return _loc1_;
         }
         §§goto(addr75);
      }
      
      private function _CityWheelTab_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "background_buff";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr66);
               }
            }
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _CityWheelTab_Group9_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.left = 5;
            if(_loc2_)
            {
               _loc1_.top = 6;
               if(!_loc3_)
               {
                  _loc1_.width = 69;
                  if(_loc2_)
                  {
                     _loc1_.height = 69;
                     if(_loc2_)
                     {
                        _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib11_i(),this._CityWheelTab_BriskImageDynaLib12_i(),this._CityWheelTab_BriskImageDynaLib13_c(),this._CityWheelTab_BriskImageDynaLib14_i(),this._CityWheelTab_BriskImageDynaLib15_i(),this._CityWheelTab_BriskImageDynaLib16_i()];
                        if(!_loc3_)
                        {
                           _loc1_.addEventListener("rollOver",this.__bufftokenGroup_rollOver);
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr131);
               }
               addr94:
               _loc1_.id = "bufftokenGroup";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr131);
            }
            this.bufftokenGroup = _loc1_;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr131);
         }
         _loc1_.addEventListener("rollOut",this.__bufftokenGroup_rollOut);
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.addEventListener("click",this.__bufftokenGroup_click);
            if(!_loc3_)
            {
               §§goto(addr94);
            }
         }
         addr131:
         BindingManager.executeBindings(this,"bufftokenGroup",this.bufftokenGroup);
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib11_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "token_background";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "tokenBuff";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr80);
            }
            addr74:
            BindingManager.executeBindings(this,"tokenBuff",this.tokenBuff);
            §§goto(addr80);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr80);
         }
         this.tokenBuff = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr74);
         }
         addr80:
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib12_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "token_background_locked";
               if(!_loc3_)
               {
                  _loc1_.visible = false;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr98);
               }
               §§goto(addr76);
            }
            _loc1_.id = "tokenBuffDeactivated";
            if(!(_loc3_ && _loc2_))
            {
               addr76:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr98);
         }
         addr98:
         this.tokenBuffDeactivated = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"tokenBuffDeactivated",this.tokenBuffDeactivated);
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib13_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "token_icon_sparkle";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.top = -8;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            _loc1_.left = -3;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib14_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "token_icon_buff";
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr94:
                  this.tokenIconBuff = _loc1_;
                  if(_loc3_)
                  {
                     BindingManager.executeBindings(this,"tokenIconBuff",this.tokenIconBuff);
                  }
               }
               §§goto(addr105);
            }
         }
         _loc1_.verticalCenter = 0;
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "tokenIconBuff";
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr94);
         }
         addr105:
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib15_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.left = 48;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.top = -1;
               if(_loc2_)
               {
                  _loc1_.dynaLibName = "gui_main_hud";
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.dynaBmpSourceName = "ui_mainbar_icon_add";
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.id = "plusBuff";
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr93);
         }
         this.plusBuff = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"plusBuff",this.plusBuff);
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib16_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.left = 48;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.top = -5;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.dynaLibName = "gui_popups_citywheel";
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.dynaBmpSourceName = "token_icon_lock";
                     if(!_loc3_)
                     {
                        _loc1_.visible = false;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           _loc1_.includeInLayout = false;
                           if(_loc2_)
                           {
                              _loc1_.id = "tokenIconLock";
                              if(_loc3_)
                              {
                              }
                           }
                           if(!_loc1_.document)
                           {
                              if(_loc3_ && Boolean(_loc1_))
                              {
                              }
                              §§goto(addr119);
                           }
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr119);
            }
            §§goto(addr113);
         }
         this.tokenIconLock = _loc1_;
         if(_loc2_)
         {
            addr113:
            BindingManager.executeBindings(this,"tokenIconLock",this.tokenIconLock);
            §§goto(addr119);
         }
         addr119:
         return _loc1_;
      }
      
      public function __bufftokenGroup_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.tokenBuff_rollOverHandler(param1);
         }
      }
      
      public function __bufftokenGroup_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.tokenBuff_rollOutHandler(param1);
         }
      }
      
      public function __bufftokenGroup_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.buyBuffsHandler(param1);
         }
      }
      
      private function _CityWheelTab_Group10_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.top = 16;
            if(_loc2_ || _loc3_)
            {
            }
            addr82:
            _loc1_.document = this;
            §§goto(addr85);
         }
         _loc1_.left = 100;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib17_i(),this._CityWheelTab_WheelComponent2_i(),this._CityWheelTab_BriskImageDynaLib18_c(),this._CityWheelTab_LocaLabel4_i(),this._CityWheelTab_BriskImageDynaLib19_c(),this._CityWheelTab_BriskImageDynaLib20_c(),this._CityWheelTab_UiInfolayerAlignmentLine2_i()];
            if(_loc2_ || _loc2_)
            {
            }
            addr85:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr82);
            }
         }
         §§goto(addr82);
      }
      
      private function _CityWheelTab_BriskImageDynaLib17_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr90);
         }
         _loc1_.dynaBmpSourceName = "colorbackground_buff";
         if(!_loc2_)
         {
            _loc1_.id = "colorBackgroundBuff";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr74:
               this.colorBackgroundBuff = _loc1_;
               if(!(_loc2_ && _loc3_))
               {
                  addr84:
                  BindingManager.executeBindings(this,"colorBackgroundBuff",this.colorBackgroundBuff);
               }
            }
            addr90:
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr74);
         }
         §§goto(addr84);
      }
      
      private function _CityWheelTab_WheelComponent2_i() : WheelComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:WheelComponent = new WheelComponent();
         if(_loc3_)
         {
            _loc1_.width = 520;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 62;
               if(_loc3_)
               {
                  _loc1_.elementWidth = 130;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.itemRenderer = this._CityWheelTab_ClassFactory2_c();
                     if(_loc3_)
                     {
                     }
                     addr75:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
               this.wheelBuff = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr96);
            }
            §§goto(addr90);
         }
         _loc1_.id = "wheelBuff";
         if(_loc3_ || _loc3_)
         {
            §§goto(addr75);
         }
         addr90:
         BindingManager.executeBindings(this,"wheelBuff",this.wheelBuff);
         addr96:
         return _loc1_;
      }
      
      private function _CityWheelTab_ClassFactory2_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = CityWheelBuffItemRenderer;
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib18_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc3_)
            {
            }
            addr79:
            _loc1_.document = this;
            §§goto(addr82);
         }
         _loc1_.dynaBmpSourceName = "shadow_buff";
         if(_loc3_)
         {
            _loc1_.top = -1;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.left = -1;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mouseEnabled = false;
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            addr82:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _CityWheelTab_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_)
            {
            }
            §§goto(addr45);
         }
         _loc1_.styleName = "flavorText";
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.maxWidth = 180;
            if(_loc2_)
            {
            }
            §§goto(addr45);
         }
         _loc1_.width = 180;
         if(!_loc2_)
         {
            addr45:
            _loc1_.left = 10;
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = -9;
               if(_loc3_)
               {
                  addr67:
                  _loc1_.setStyle("textAlign","left");
                  if(_loc3_)
                  {
                     _loc1_.id = "wheelStateBuffLabel";
                     if(_loc3_ || Boolean(this))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(this))
                           {
                              _loc1_.document = this;
                              if(_loc2_)
                              {
                              }
                           }
                        }
                     }
                     §§goto(addr116);
                  }
                  this.wheelStateBuffLabel = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr116);
               }
            }
            BindingManager.executeBindings(this,"wheelStateBuffLabel",this.wheelStateBuffLabel);
            addr116:
            return _loc1_;
         }
         §§goto(addr67);
      }
      
      private function _CityWheelTab_BriskImageDynaLib19_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc2_ || _loc3_)
            {
            }
            addr73:
            _loc1_.document = this;
            §§goto(addr76);
         }
         _loc1_.dynaBmpSourceName = "wheel_spark";
         if(!_loc3_)
         {
            _loc1_.top = -23;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.left = -13;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _CityWheelTab_BriskImageDynaLib20_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc3_)
            {
            }
            §§goto(addr48);
         }
         _loc1_.dynaBmpSourceName = "wheel_spark";
         if(!_loc3_)
         {
            addr48:
            _loc1_.top = -12;
            if(!_loc3_)
            {
               _loc1_.left = 502;
               if(_loc3_)
               {
               }
               §§goto(addr63);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr63);
               }
            }
            §§goto(addr63);
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CityWheelTab_UiInfolayerAlignmentLine2_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_)
         {
            _loc1_.left = 0;
            if(_loc3_)
            {
            }
            §§goto(addr35);
         }
         _loc1_.top = 40;
         if(!_loc2_)
         {
            _loc1_.right = 0;
            if(_loc2_)
            {
            }
            §§goto(addr47);
         }
         addr35:
         _loc1_.lineId = 1;
         if(_loc3_)
         {
            addr47:
            _loc1_.id = "uiInfolayerAlignmentLine2";
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               addr84:
               this.uiInfolayerAlignmentLine2 = _loc1_;
               if(_loc3_)
               {
                  BindingManager.executeBindings(this,"uiInfolayerAlignmentLine2",this.uiInfolayerAlignmentLine2);
               }
            }
            §§goto(addr95);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr84);
         }
         addr95:
         return _loc1_;
      }
      
      private function _CityWheelTab_Group11_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.left = 242;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.top = -3;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mouseEnabled = false;
                  if(_loc3_)
                  {
                  }
                  addr72:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib21_c(),this._CityWheelTab_Group12_c()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr72);
            }
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib21_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.mouseEnabled = false;
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_citywheel";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.dynaBmpSourceName = "reward_frame";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _CityWheelTab_Group12_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.left = 10;
            if(_loc3_)
            {
               _loc1_.mouseEnabled = false;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._CityWheelTab_Group13_i(),this._CityWheelTab_Group14_i()];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr71);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _CityWheelTab_Group13_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 50;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.width = 152;
               if(_loc3_)
               {
                  _loc1_.height = 62;
                  if(_loc3_)
                  {
                  }
                  addr112:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr117:
                     this.spinLockGroup = _loc1_;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        addr127:
                        BindingManager.executeBindings(this,"spinLockGroup",this.spinLockGroup);
                     }
                  }
               }
               addr90:
               _loc1_.id = "spinLockGroup";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        §§goto(addr112);
                     }
                     §§goto(addr127);
                  }
               }
               §§goto(addr117);
            }
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib22_i(),this._CityWheelTab_BriskImageDynaLib23_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.addEventListener("rollOver",this.__spinLockGroup_rollOver);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               _loc1_.addEventListener("rollOut",this.__spinLockGroup_rollOut);
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr90);
               }
            }
            §§goto(addr117);
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib22_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "lock_background";
               if(_loc2_)
               {
               }
               addr76:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr88:
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr103:
                     BindingManager.executeBindings(this,"lockBackgroundMain",this.lockBackgroundMain);
                  }
               }
               this.lockBackgroundMain = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr103);
               }
            }
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.visible = false;
               if(!_loc3_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr76);
            }
            _loc1_.id = "lockBackgroundMain";
            if(_loc2_)
            {
            }
            §§goto(addr76);
         }
         §§goto(addr88);
      }
      
      private function _CityWheelTab_BriskImageDynaLib23_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr108);
         }
         _loc1_.dynaBmpSourceName = "lock_icon_token";
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr66);
         }
         _loc1_.verticalCenter = 0;
         if(_loc2_)
         {
            _loc1_.visible = false;
            if(!_loc3_)
            {
               §§goto(addr66);
            }
            §§goto(addr76);
         }
         addr66:
         _loc1_.includeInLayout = false;
         if(_loc2_ || _loc3_)
         {
            addr76:
            _loc1_.id = "lockIconMain";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr108);
         }
         this.lockIconMain = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr108);
         }
         addr108:
         BindingManager.executeBindings(this,"lockIconMain",this.lockIconMain);
         return _loc1_;
      }
      
      public function __spinLockGroup_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.lockGroupRollOverHandler(param1);
         }
      }
      
      public function __spinLockGroup_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.lockGroupRollOutHandler(param1);
         }
      }
      
      private function _CityWheelTab_Group14_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.top = 151;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.width = 152;
               if(!_loc3_)
               {
                  _loc1_.height = 62;
                  if(_loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr118);
                  }
                  addr84:
                  _loc1_.addEventListener("rollOut",this.__buffLockGroup_rollOut);
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.id = "buffLockGroup";
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr123);
                  }
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr118);
                     }
                     addr118:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                        addr123:
                        this.buffLockGroup = _loc1_;
                        if(_loc2_ || _loc2_)
                        {
                        }
                        §§goto(addr139);
                     }
                     BindingManager.executeBindings(this,"buffLockGroup",this.buffLockGroup);
                     addr139:
                     return _loc1_;
                  }
                  §§goto(addr123);
               }
            }
         }
         _loc1_.mxmlContent = [this._CityWheelTab_BriskImageDynaLib24_i(),this._CityWheelTab_BriskImageDynaLib25_i(),this._CityWheelTab_BriskImageDynaLib26_i()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.addEventListener("rollOver",this.__buffLockGroup_rollOver);
            if(!_loc3_)
            {
               §§goto(addr84);
            }
         }
         §§goto(addr84);
      }
      
      private function _CityWheelTab_BriskImageDynaLib24_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "lock_background";
               if(_loc2_)
               {
               }
               §§goto(addr56);
            }
            addr51:
            _loc1_.includeInLayout = false;
            if(!_loc3_)
            {
               §§goto(addr56);
            }
            §§goto(addr83);
         }
         _loc1_.visible = false;
         if(!_loc3_)
         {
            §§goto(addr51);
         }
         addr56:
         _loc1_.id = "lockBackgroundBuff";
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  addr83:
                  _loc1_.document = this;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr104);
            }
            this.lockBackgroundBuff = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"lockBackgroundBuff",this.lockBackgroundBuff);
         addr104:
         return _loc1_;
      }
      
      private function _CityWheelTab_BriskImageDynaLib25_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "lock_icon_token";
               if(_loc3_)
               {
               }
               addr77:
               _loc1_.id = "lockIconBuffToken";
               if(_loc2_)
               {
               }
               addr99:
               this.lockIconBuffToken = _loc1_;
               if(!_loc2_)
               {
                  addr104:
                  BindingManager.executeBindings(this,"lockIconBuffToken",this.lockIconBuffToken);
               }
               §§goto(addr110);
            }
            addr89:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr110:
                  return _loc1_;
               }
               §§goto(addr104);
            }
            §§goto(addr99);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr99);
         }
         _loc1_.visible = false;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.includeInLayout = false;
            if(_loc3_)
            {
               §§goto(addr77);
            }
            §§goto(addr89);
         }
         §§goto(addr104);
      }
      
      private function _CityWheelTab_BriskImageDynaLib26_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "lock_icon_lock";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.visible = false;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        §§goto(addr129);
                     }
                  }
               }
               §§goto(addr113);
            }
            §§goto(addr96);
         }
         _loc1_.includeInLayout = false;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "lockIconBuffLock";
            if(_loc2_)
            {
               addr96:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr123);
                  }
               }
               §§goto(addr113);
            }
         }
         addr113:
         this.lockIconBuffLock = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            addr123:
            BindingManager.executeBindings(this,"lockIconBuffLock",this.lockIconBuffLock);
         }
         addr129:
         return _loc1_;
      }
      
      public function __buffLockGroup_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.lockGroupRollOverHandler(param1);
         }
      }
      
      public function __buffLockGroup_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.lockGroupRollOutHandler(param1);
         }
      }
      
      private function _CityWheelTab_Group15_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._CityWheelTab_MultistateButton1_i()];
               if(_loc3_ && _loc2_)
               {
               }
               addr65:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr65);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityWheelTab_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 180;
            if(_loc3_)
            {
               _loc1_.left = 306;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr91);
            }
            §§goto(addr81);
         }
         _loc1_.addEventListener("click",this.__actionButton_click);
         if(!_loc2_)
         {
            _loc1_.id = "actionButton";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     addr81:
                     _loc1_.document = this;
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr91);
                  }
               }
            }
            §§goto(addr91);
         }
         addr91:
         this.actionButton = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"actionButton",this.actionButton);
         }
         return _loc1_;
      }
      
      public function __actionButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.actionButton_clickHandler(param1);
         }
      }
      
      public function ___CityWheelTab_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      public function ___CityWheelTab_Group1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.removedFromStageHandler(param1);
         }
      }
      
      private function _CityWheelTab_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_ || _loc1_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr93);
            }
            §§goto(addr72);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc2_)
         {
            §§push(0);
            if(!_loc3_)
            {
               §§pop()[§§pop()] = new Binding(this,function():uint
               {
                  return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
               },null,"uiInfolayerAlignmentLine.alignment");
               if(!(_loc3_ && _loc1_))
               {
                  addr72:
                  §§push(§§newactivation());
                  if(_loc2_ || _loc2_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(_loc2_)
                     {
                        addr84:
                        §§pop()[1] = new Binding(this,function():uint
                        {
                           return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
                        },null,"uiInfolayerAlignmentLine2.alignment");
                        addr91:
                        §§push(§§newactivation());
                        addr83:
                     }
                     §§goto(addr93);
                  }
                  addr93:
                  return §§pop().§§slot[1];
               }
               §§goto(addr91);
            }
            §§goto(addr84);
         }
         §§goto(addr83);
      }
      
      [Bindable(event="propertyChange")]
      public function get actionButton() : MultistateButton
      {
         return this._1022398728actionButton;
      }
      
      public function set actionButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1022398728actionButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1022398728actionButton = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"actionButton",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buffLockGroup() : Group
      {
         return this._1184087807buffLockGroup;
      }
      
      public function set buffLockGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1184087807buffLockGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1184087807buffLockGroup = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buffLockGroup",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bufftokenGroup() : Group
      {
         return this._513153895bufftokenGroup;
      }
      
      public function set bufftokenGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._513153895bufftokenGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._513153895bufftokenGroup = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bufftokenGroup",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get colorBackgroundBuff() : BriskImageDynaLib
      {
         return this._1223187228colorBackgroundBuff;
      }
      
      public function set colorBackgroundBuff(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1223187228colorBackgroundBuff;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr43:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"colorBackgroundBuff",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1223187228colorBackgroundBuff = param1;
         if(!_loc4_)
         {
            §§goto(addr43);
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get colorBackgroundMain() : BriskImageDynaLib
      {
         return this._1222878646colorBackgroundMain;
      }
      
      public function set colorBackgroundMain(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1222878646colorBackgroundMain;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1222878646colorBackgroundMain = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"colorBackgroundMain",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get eventTimer() : SlimProgressBarTimer
      {
         return this._973878475eventTimer;
      }
      
      public function set eventTimer(param1:SlimProgressBarTimer) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._973878475eventTimer;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._973878475eventTimer = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventTimer",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourLabel() : LocaLabel
      {
         return this._949820541flavourLabel;
      }
      
      public function set flavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._949820541flavourLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._949820541flavourLabel = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerTextLabel() : LocaLabel
      {
         return this._1105049158headerTextLabel;
      }
      
      public function set headerTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1105049158headerTextLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerTextLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1105049158headerTextLabel = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get lockBackgroundBuff() : BriskImageDynaLib
      {
         return this._895124308lockBackgroundBuff;
      }
      
      public function set lockBackgroundBuff(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._895124308lockBackgroundBuff;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._895124308lockBackgroundBuff = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockBackgroundBuff",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get lockBackgroundMain() : BriskImageDynaLib
      {
         return this._894815726lockBackgroundMain;
      }
      
      public function set lockBackgroundMain(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._894815726lockBackgroundMain;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._894815726lockBackgroundMain = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockBackgroundMain",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get lockIconBuffLock() : BriskImageDynaLib
      {
         return this._967110786lockIconBuffLock;
      }
      
      public function set lockIconBuffLock(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._967110786lockIconBuffLock;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this._967110786lockIconBuffLock = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockIconBuffLock",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get lockIconBuffToken() : BriskImageDynaLib
      {
         return this._76940926lockIconBuffToken;
      }
      
      public function set lockIconBuffToken(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._76940926lockIconBuffToken;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._76940926lockIconBuffToken = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockIconBuffToken",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get lockIconMain() : BriskImageDynaLib
      {
         return this._385327133lockIconMain;
      }
      
      public function set lockIconMain(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385327133lockIconMain;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr73);
         }
         this._385327133lockIconMain = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockIconMain",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get plusBuff() : BriskImageDynaLib
      {
         return this._1849690867plusBuff;
      }
      
      public function set plusBuff(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1849690867plusBuff;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1849690867plusBuff = param1;
                  if(_loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusBuff",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get plusMain() : BriskImageDynaLib
      {
         return this._1849382285plusMain;
      }
      
      public function set plusMain(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1849382285plusMain;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusMain",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1849382285plusMain = param1;
         if(_loc3_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get spinLockGroup() : Group
      {
         return this._895412750spinLockGroup;
      }
      
      public function set spinLockGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._895412750spinLockGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._895412750spinLockGroup = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"spinLockGroup",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get tokenBuff() : BriskImageDynaLib
      {
         return this._140958188tokenBuff;
      }
      
      public function set tokenBuff(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._140958188tokenBuff;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._140958188tokenBuff = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tokenBuff",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get tokenBuffDeactivated() : BriskImageDynaLib
      {
         return this._2102140700tokenBuffDeactivated;
      }
      
      public function set tokenBuffDeactivated(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2102140700tokenBuffDeactivated;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2102140700tokenBuffDeactivated = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tokenBuffDeactivated",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get tokenGroup() : Group
      {
         return this._79273990tokenGroup;
      }
      
      public function set tokenGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._79273990tokenGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._79273990tokenGroup = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tokenGroup",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get tokenIconBuff() : BriskImageDynaLib
      {
         return this._1825295995tokenIconBuff;
      }
      
      public function set tokenIconBuff(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1825295995tokenIconBuff;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1825295995tokenIconBuff = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tokenIconBuff",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get tokenIconLock() : BriskImageDynaLib
      {
         return this._1825003939tokenIconLock;
      }
      
      public function set tokenIconLock(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1825003939tokenIconLock;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1825003939tokenIconLock = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tokenIconLock",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get tokenIconMain() : BriskImageDynaLib
      {
         return this._1824987413tokenIconMain;
      }
      
      public function set tokenIconMain(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1824987413tokenIconMain;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1824987413tokenIconMain = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tokenIconMain",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get tokenMain() : BriskImageDynaLib
      {
         return this._141266770tokenMain;
      }
      
      public function set tokenMain(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._141266770tokenMain;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._141266770tokenMain = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tokenMain",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get tokenMainDeactivated() : BriskImageDynaLib
      {
         return this._1025249346tokenMainDeactivated;
      }
      
      public function set tokenMainDeactivated(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1025249346tokenMainDeactivated;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1025249346tokenMainDeactivated = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tokenMainDeactivated",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine2() : UiInfolayerAlignmentLine
      {
         return this._878929322uiInfolayerAlignmentLine2;
      }
      
      public function set uiInfolayerAlignmentLine2(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._878929322uiInfolayerAlignmentLine2;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._878929322uiInfolayerAlignmentLine2 = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine2",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get wheelBuff() : WheelComponent
      {
         return this._1333110194wheelBuff;
      }
      
      public function set wheelBuff(param1:WheelComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1333110194wheelBuff;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1333110194wheelBuff = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"wheelBuff",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get wheelMain() : WheelComponent
      {
         return this._1332801612wheelMain;
      }
      
      public function set wheelMain(param1:WheelComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1332801612wheelMain;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1332801612wheelMain = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"wheelMain",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get wheelStateBuffLabel() : LocaLabel
      {
         return this._1166052085wheelStateBuffLabel;
      }
      
      public function set wheelStateBuffLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1166052085wheelStateBuffLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1166052085wheelStateBuffLabel = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"wheelStateBuffLabel",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get wheelStateMainLabel() : LocaLabel
      {
         return this._1473106075wheelStateMainLabel;
      }
      
      public function set wheelStateMainLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1473106075wheelStateMainLabel;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1473106075wheelStateMainLabel = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"wheelStateMainLabel",_loc2_,param1));
         addr73:
      }
   }
}

