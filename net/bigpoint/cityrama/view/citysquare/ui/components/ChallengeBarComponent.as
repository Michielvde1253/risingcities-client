package net.bigpoint.cityrama.view.citysquare.ui.components
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Expo;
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
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.view.citysquare.ui.vo.ChallengeBarVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.events.BriskImageDynaLibEvent;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   use namespace mx_internal;
   
   public class ChallengeBarComponent extends Group implements IBindingClient
   {
      public static const UPSELL_GOOD:String = "UPSELL_GOOD";
      
      public static const OPEN_PAYMENT:String = "OPEN_PAYMENT";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         UPSELL_GOOD = "UPSELL_GOOD";
         if(!(_loc2_ && _loc1_))
         {
            OPEN_PAYMENT = "OPEN_PAYMENT";
         }
      }
      
      private var _97299bar:HGroup;
      
      private var _1396262968barEnd:BriskImageDynaLib;
      
      private var _334036562barTint:HGroup;
      
      private var _1089021804eventStepProgressBarLabel:LocaLabel;
      
      private var _1240248862goodBg:BriskImageDynaLib;
      
      private var _273241018mainGroup:Group;
      
      private var _1565735381movingGood:BriskImageDynaLib;
      
      private var _1440572180movingGoodGroup:HGroup;
      
      private var _937542070rcIcon:BriskImageDynaLib;
      
      private var _110699445staticGood:BriskImageDynaLib;
      
      private var _74854140staticTargetGood:BriskImageDynaLib;
      
      private var _2040933149staticTargetGoodGroup:Group;
      
      private var _2141414911upsellButton:DynamicPlusButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public var barPercentWidth:Number = 0;
      
      private var _animationIsPlaying:Boolean;
      
      private var _progressText:String = "";
      
      private var _upsellText:String = "";
      
      private var _progress:Number;
      
      private var _animationTween:TweenMax;
      
      private var _data:ChallengeBarVo;
      
      private var _dataIsDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ChallengeBarComponent()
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
               if(!_loc3_)
               {
                  addr276:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[4] = 0;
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
                           while(true)
                           {
                              if(§§pop() < §§pop().§§slot[1].length)
                              {
                                 Binding(bindings[i]).execute();
                                 if(!(_loc4_ || Boolean(this)))
                                 {
                                    break;
                                 }
                                 §§push(§§newactivation());
                                 if(!(_loc4_ || _loc3_))
                                 {
                                    continue loop1;
                                 }
                                 §§push(§§pop().§§slot[4]);
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    §§push(uint(§§pop() + 1));
                                    if(!_loc4_)
                                    {
                                       continue loop2;
                                    }
                                 }
                                 §§push(§§newactivation());
                                 if(!_loc4_)
                                 {
                                    continue;
                                 }
                                 §§pop().§§slot[4] = §§pop();
                                 if(_loc4_ || Boolean(this))
                                 {
                                    break;
                                 }
                              }
                              return;
                           }
                           continue loop0;
                        }
                     }
                  }
               }
               addr61:
               this.mx_internal::_bindingsByDestination = {};
               if(_loc4_ || _loc1_)
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(!_loc3_)
                  {
                     super();
                     addr121:
                     if(_loc4_)
                     {
                        mx_internal::_document = this;
                        if(_loc4_ || _loc1_)
                        {
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§pop().§§slot[1] = this._ChallengeBarComponent_bindingsSetup();
                              if(_loc3_)
                              {
                              }
                           }
                           §§goto(addr276);
                        }
                        addr275:
                        §§goto(addr276);
                        §§push(§§newactivation());
                     }
                     §§push(§§newactivation());
                     if(!(_loc3_ && _loc3_))
                     {
                        §§pop().§§slot[3] = this;
                        if(_loc3_ && _loc2_)
                        {
                        }
                        addr229:
                        mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                        if(_loc4_)
                        {
                           this.percentHeight = 100;
                           if(_loc4_)
                           {
                              this.percentWidth = 100;
                              if(_loc4_)
                              {
                                 addr256:
                                 this.mxmlContent = [this._ChallengeBarComponent_HGroup1_c()];
                                 if(_loc4_ || _loc3_)
                                 {
                                 }
                                 §§goto(addr275);
                              }
                           }
                        }
                        this.addEventListener("creationComplete",this.___ChallengeBarComponent_Group1_creationComplete);
                        if(!_loc3_)
                        {
                           §§goto(addr275);
                        }
                     }
                     §§goto(addr276);
                  }
                  §§push(§§newactivation());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§pop().§§slot[2] = [];
                     if(_loc4_ || _loc1_)
                     {
                        §§goto(addr121);
                     }
                     addr196:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return ChallengeBarComponent[param1];
                     },bindings,watchers);
                     if(_loc4_ || Boolean(this))
                     {
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(!_loc3_)
                        {
                           §§goto(addr229);
                        }
                        §§goto(addr275);
                     }
                     §§goto(addr256);
                  }
                  addr179:
                  §§pop().§§slot[5]["init"](null);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr196);
                  }
                  §§goto(addr276);
               }
               if(_watcherSetupUtil == null)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     addr149:
                     §§push(§§newactivation());
                     if(_loc3_ && _loc1_)
                     {
                     }
                     §§goto(addr179);
                  }
               }
               §§goto(addr196);
            }
            §§pop().§§slot[5] = §§pop();
            if(!_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || _loc1_)
               {
                  this.mx_internal::_watchers = [];
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr61);
                  }
                  §§goto(addr149);
               }
               §§goto(addr229);
            }
            §§goto(addr256);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_citysquare_ui_components_ChallengeBarComponentWatcherSetupUtil");
         if(_loc4_)
         {
            §§push(§§newactivation());
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr179);
            }
         }
         §§goto(addr276);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            ChallengeBarComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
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
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = 0;
         if(_loc3_)
         {
            if(getStyle("tint") == null)
            {
               if(_loc3_)
               {
                  §§push(53236);
                  if(!_loc4_)
                  {
                     _loc2_ = §§pop();
                     if(_loc4_)
                     {
                     }
                  }
               }
               addr61:
               TweenMax.to(this.barTint,0,{"tint":_loc2_});
            }
            else
            {
               §§push(getStyle("tint") as uint);
            }
            _loc2_ = §§pop();
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr61);
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._dataIsDirty);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(_loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr50);
                  }
                  §§pop();
                  if(!_loc2_)
                  {
                     §§push(this._data);
                     if(_loc1_ || _loc1_)
                     {
                        §§push(§§pop());
                        if(!_loc2_)
                        {
                           addr50:
                           if(§§pop())
                           {
                              addr184:
                              if(!_loc2_)
                              {
                                 this._dataIsDirty = false;
                                 if(_loc1_)
                                 {
                                    addr60:
                                    §§push(this._data.isEventGood);
                                 }
                              }
                              §§push(this.staticGood);
                              if(!(_loc2_ && _loc1_))
                              {
                                 addr196:
                                 addr195:
                                 §§push(this._data.eventGFXId.toString() + "_gui_popups_smallGoodIcons");
                                 if(_loc1_)
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(_loc1_)
                                    {
                                       §§push(this.staticGood);
                                       if(_loc1_)
                                       {
                                          addr333:
                                          §§push("small_");
                                          if(_loc1_)
                                          {
                                             §§push(this._data);
                                             if(_loc1_)
                                             {
                                                §§push(§§pop().goodGFXId);
                                                if(_loc1_ || _loc1_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(!_loc2_)
                                                   {
                                                      §§pop().dynaBmpSourceName = §§pop();
                                                      if(!(_loc2_ && _loc1_))
                                                      {
                                                         addr353:
                                                         §§push(this.upsellButton);
                                                         if(_loc1_ || _loc1_)
                                                         {
                                                            §§push(this._data);
                                                            if(_loc1_)
                                                            {
                                                               §§push(§§pop().currentValue < this._data.maxValue);
                                                               if(_loc1_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§pop();
                                                                        if(_loc1_ || _loc1_)
                                                                        {
                                                                           §§push(this._data);
                                                                           if(_loc1_)
                                                                           {
                                                                              §§push(§§pop().upsellingPrice);
                                                                              if(!_loc2_)
                                                                              {
                                                                                 §§push(§§pop() > 0);
                                                                                 if(_loc2_ && _loc2_)
                                                                                 {
                                                                                 }
                                                                                 addr487:
                                                                                 §§pop().showSparkle = §§pop();
                                                                                 if(_loc1_ || _loc1_)
                                                                                 {
                                                                                    addr502:
                                                                                    this._progress = this.progress;
                                                                                    if(_loc1_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 addr517:
                                                                                 this.setToolTips();
                                                                              }
                                                                              addr480:
                                                                              §§pop().priceToConfirm = §§pop();
                                                                              if(_loc1_)
                                                                              {
                                                                                 addr483:
                                                                                 §§goto(addr502);
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                     addr436:
                                                                     §§pop().showPlus = §§pop();
                                                                     if(_loc1_ || Boolean(this))
                                                                     {
                                                                     }
                                                                     §§goto(addr483);
                                                                  }
                                                               }
                                                               §§pop().enabled = §§pop();
                                                               if(!(_loc2_ && _loc1_))
                                                               {
                                                                  addr409:
                                                                  §§push(this.upsellButton);
                                                                  if(_loc1_ || _loc1_)
                                                                  {
                                                                     if(§§pop().enabled)
                                                                     {
                                                                        if(!_loc2_)
                                                                        {
                                                                           addr477:
                                                                           §§push(this.upsellButton);
                                                                           if(_loc1_)
                                                                           {
                                                                              §§push(this._data);
                                                                              if(_loc1_)
                                                                              {
                                                                              }
                                                                              addr479:
                                                                              §§goto(addr480);
                                                                              §§push(§§pop().upsellingPrice);
                                                                           }
                                                                           §§goto(addr479);
                                                                           §§push(this._data);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(this.upsellButton);
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                            §§push(§§pop().upsellingAffordable);
                                                            if(!_loc2_)
                                                            {
                                                               §§push(!§§pop());
                                                               if(_loc1_)
                                                               {
                                                                  §§goto(addr436);
                                                               }
                                                            }
                                                            addr460:
                                                            §§pop().showSparkle = §§pop();
                                                            if(!(_loc2_ && Boolean(this)))
                                                            {
                                                               addr468:
                                                               §§push(this.upsellButton);
                                                               if(!(_loc2_ && _loc1_))
                                                               {
                                                                  §§goto(addr477);
                                                               }
                                                            }
                                                            §§goto(addr517);
                                                         }
                                                         §§goto(addr487);
                                                         §§push(false);
                                                      }
                                                      else
                                                      {
                                                         addr260:
                                                         §§push(this.movingGood);
                                                         if(_loc1_ || _loc2_)
                                                         {
                                                            addr269:
                                                            §§push("gui_popups_smallGoodIcons");
                                                            if(_loc1_)
                                                            {
                                                               addr272:
                                                               §§pop().dynaLibName = §§pop();
                                                               if(_loc2_)
                                                               {
                                                               }
                                                               addr316:
                                                               §§push(this.staticGood);
                                                               if(_loc2_ && Boolean(this))
                                                               {
                                                               }
                                                            }
                                                            addr289:
                                                            §§pop().dynaBmpSourceName = §§pop() + this._data.goodGFXId;
                                                            addr285:
                                                            addr288:
                                                            addr287:
                                                            if(_loc1_ || Boolean(this))
                                                            {
                                                               addr300:
                                                               this.goodBg.dynaBmpSourceName = "ressource_cardboard_mini";
                                                               if(!(_loc2_ && _loc2_))
                                                               {
                                                                  §§push(this.staticGood);
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§pop().dynaSWFFileName = null;
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§goto(addr316);
                                                                     }
                                                                     §§goto(addr409);
                                                                  }
                                                               }
                                                               §§goto(addr353);
                                                            }
                                                            §§push(this.staticGood);
                                                         }
                                                         §§push("small_");
                                                         if(!(_loc2_ && Boolean(this)))
                                                         {
                                                            §§goto(addr285);
                                                         }
                                                         §§goto(addr289);
                                                      }
                                                      addr508:
                                                      this.updateBar();
                                                      if(!(_loc2_ && _loc2_))
                                                      {
                                                         §§goto(addr487);
                                                      }
                                                   }
                                                }
                                                addr350:
                                                §§pop().dynaBmpSourceName = §§pop() + §§pop();
                                                addr349:
                                                if(!_loc2_)
                                                {
                                                   §§goto(addr353);
                                                }
                                                §§goto(addr508);
                                             }
                                             addr348:
                                             §§goto(addr349);
                                             §§push(§§pop().goodGFXId);
                                          }
                                          §§pop().dynaLibName = §§pop();
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§goto(addr289);
                                          }
                                          §§goto(addr477);
                                       }
                                       addr343:
                                       §§push("small_");
                                       if(_loc1_)
                                       {
                                       }
                                       §§goto(addr350);
                                    }
                                 }
                                 §§goto(addr348);
                                 §§push(this._data);
                              }
                              §§push("gui_popups_smallGoodIcons");
                              if(_loc1_ || _loc1_)
                              {
                                 §§goto(addr333);
                              }
                              §§goto(addr350);
                           }
                           return;
                        }
                     }
                     §§goto(addr60);
                  }
               }
               if(§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(this.goodBg);
                     if(!_loc2_)
                     {
                        §§push("eventgood_cardboard_mini");
                        if(_loc1_ || _loc2_)
                        {
                           §§pop().dynaBmpSourceName = §§pop();
                           if(_loc1_ || Boolean(this))
                           {
                              addr244:
                              §§push(this.movingGood);
                              if(!_loc2_)
                              {
                                 §§push(this._data);
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop().eventGFXId);
                                    if(_loc1_ || _loc1_)
                                    {
                                       §§pop().dynaSWFFileName = §§pop().toString();
                                       if(!_loc2_)
                                       {
                                          §§push(this.movingGood);
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§push("small_");
                                             if(!_loc2_)
                                             {
                                                §§push(this._data);
                                                if(!_loc2_)
                                                {
                                                   §§push(§§pop().goodGFXId);
                                                   if(!_loc2_)
                                                   {
                                                      §§push(§§pop() + §§pop());
                                                      if(_loc2_ && _loc1_)
                                                      {
                                                      }
                                                      §§goto(addr289);
                                                   }
                                                   §§goto(addr288);
                                                }
                                                §§goto(addr287);
                                             }
                                             §§pop().dynaBmpSourceName = §§pop();
                                             if(_loc1_)
                                             {
                                                §§push(this.movingGood);
                                                if(_loc1_)
                                                {
                                                   §§push(this._data);
                                                }
                                                §§goto(addr487);
                                             }
                                             §§goto(addr409);
                                          }
                                          §§goto(addr269);
                                       }
                                       §§goto(addr353);
                                    }
                                    addr146:
                                    §§push(§§pop().toString() + "_gui_popups_smallGoodIcons");
                                    if(_loc1_)
                                    {
                                       §§pop().dynaLibName = §§pop();
                                       if(!(_loc2_ && _loc1_))
                                       {
                                          §§push(this.staticGood);
                                          if(_loc1_)
                                          {
                                             §§push(this._data);
                                             if(!_loc2_)
                                             {
                                                §§push(§§pop().eventGFXId);
                                                if(!(_loc2_ && _loc2_))
                                                {
                                                   §§pop().dynaSWFFileName = §§pop().toString();
                                                   if(_loc1_ || Boolean(this))
                                                   {
                                                      §§goto(addr184);
                                                   }
                                                   §§goto(addr508);
                                                }
                                                §§goto(addr196);
                                             }
                                             §§goto(addr195);
                                          }
                                          §§goto(addr343);
                                       }
                                       §§goto(addr260);
                                    }
                                    §§goto(addr272);
                                 }
                                 §§goto(addr146);
                                 §§push(§§pop().eventGFXId);
                              }
                              §§pop().dynaSWFFileName = null;
                              if(_loc1_ || Boolean(this))
                              {
                                 §§goto(addr260);
                              }
                              §§goto(addr487);
                           }
                           §§goto(addr502);
                        }
                     }
                     §§goto(addr300);
                  }
                  §§goto(addr468);
               }
               else
               {
                  §§push(this.movingGood);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr244);
                  }
               }
               §§goto(addr260);
            }
            §§push(this.upsellButton);
            if(_loc1_ || _loc1_)
            {
               §§push(this._data);
               if(!_loc2_)
               {
                  §§push(§§pop().upsellingAffordable);
                  if(_loc1_)
                  {
                     §§goto(addr460);
                  }
                  §§goto(addr487);
               }
               §§goto(addr479);
            }
            §§goto(addr477);
         }
         §§goto(addr260);
         §§push(this.movingGood);
      }
      
      private function setToolTips() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:* = null;
         var _loc2_:* = null;
         if(_loc5_)
         {
            addr202:
            if(this._data.isEventGood)
            {
               if(_loc5_)
               {
               }
               addr210:
               this.movingGood.toolTip = this.staticGood.toolTip = _loc2_;
               if(!_loc4_)
               {
                  this.staticTargetGoodGroup.toolTip = LocaUtils.getString("rcl.citysquare.popup.tooltips","rcl.citysquare.popup.tooltips.emptybox",[_loc1_]);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     addr246:
                     this.upsellButton.toolTip = LocaUtils.getString(String("rcl.citysquare.popup.runningevent"),String("rcl.citysquare.popup.runningevent.upselling.tooltip"));
                  }
               }
               return;
               addr161:
            }
            else
            {
               §§push(LocaUtils);
               §§push("rcl.goods.goodname");
               §§push("rcl.goods.goodname.");
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  §§push(§§pop() + this._data.goodLocaleId);
               }
               §§push(§§pop().getString(§§pop(),§§pop()));
               if(_loc5_)
               {
                  var _loc3_:* = §§pop();
                  §§push(_loc3_);
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     §§push(§§pop());
                     if(_loc5_ || _loc3_)
                     {
                     }
                     addr198:
                     if(_loc5_)
                     {
                        addr201:
                        §§push(§§pop());
                     }
                  }
                  _loc1_ = §§pop();
                  §§goto(addr198);
                  §§push(_loc3_);
               }
            }
            _loc2_ = §§pop();
            if(_loc4_ && _loc3_)
            {
            }
            §§goto(addr210);
         }
         §§push(LocaUtils);
         §§push("rcl.citysquarequests.");
         if(_loc5_ || Boolean(_loc2_))
         {
            §§push(§§pop() + this._data.eventLocalId);
         }
         §§push("rcl.citysquarequests.");
         if(_loc5_ || _loc3_)
         {
            addr70:
            §§push(this._data);
            if(!_loc4_)
            {
               §§push(§§pop().eventLocalId);
               if(!(_loc4_ && _loc3_))
               {
                  §§push(§§pop() + §§pop());
                  if(_loc5_)
                  {
                     §§push(§§pop() + ".goods.goodname.");
                     if(_loc5_)
                     {
                     }
                     addr72:
                     §§push(§§pop().getString(§§pop(),§§pop()));
                     if(!_loc4_)
                     {
                        §§push(§§pop());
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           _loc1_ = §§pop();
                           if(!(_loc4_ && _loc3_))
                           {
                              §§push(LocaUtils);
                              §§push("rcl.citysquarequests.");
                              if(!_loc4_)
                              {
                                 §§push(§§pop() + this._data.eventLocalId);
                              }
                              §§push("rcl.citysquarequests.");
                              if(!(_loc4_ && Boolean(_loc1_)))
                              {
                                 addr145:
                                 §§push(this._data);
                                 if(_loc5_)
                                 {
                                    §§push(§§pop().eventLocalId);
                                    if(!(_loc4_ && Boolean(_loc1_)))
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          §§push(§§pop() + ".goods.tooltip.");
                                          if(_loc5_ || _loc3_)
                                          {
                                          }
                                          addr147:
                                          §§push(§§pop().getString(§§pop(),§§pop()));
                                          if(_loc5_ || Boolean(_loc2_))
                                          {
                                          }
                                          §§goto(addr201);
                                       }
                                    }
                                    addr146:
                                    §§goto(addr147);
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§goto(addr146);
                                 §§push(§§pop().goodLocaleId);
                              }
                              §§goto(addr145);
                              §§push(this._data);
                           }
                           §§goto(addr161);
                        }
                        §§goto(addr202);
                     }
                     §§push(§§pop());
                     if(_loc5_)
                     {
                        _loc2_ = §§pop();
                        if(!_loc4_)
                        {
                           §§goto(addr210);
                        }
                        §§goto(addr246);
                     }
                     else
                     {
                        §§goto(addr201);
                     }
                  }
               }
               addr71:
               §§goto(addr72);
               §§push(§§pop() + §§pop());
            }
            §§goto(addr71);
            §§push(§§pop().goodLocaleId);
         }
         §§goto(addr70);
         §§push(this._data);
      }
      
      private function animationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._animationIsPlaying = false;
         }
      }
      
      private function updateBar() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            §§push(this._progress);
            if(!(_loc2_ && _loc2_))
            {
               §§push(0);
               if(!_loc2_)
               {
                  addr846:
                  if(§§pop() == §§pop())
                  {
                     if(!_loc2_)
                     {
                        var _loc1_:*;
                        this.barTint.visible = _loc1_ = false;
                        this.bar.visible = _loc1_;
                        if(_loc3_)
                        {
                           §§push(this.eventStepProgressBarLabel);
                           if(_loc3_)
                           {
                              §§push("color");
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§push(8092539);
                                 if(!_loc2_)
                                 {
                                    §§pop().setStyle(§§pop(),§§pop());
                                    if(_loc3_ || _loc1_)
                                    {
                                       this.movingGoodGroup.includeInLayout = _loc1_ = false;
                                       this.movingGoodGroup.visible = _loc1_;
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          §§push(this.staticGood);
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             §§push(1);
                                             if(_loc3_)
                                             {
                                                §§pop().alpha = §§pop();
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   §§push(this.staticGood);
                                                   if(!_loc2_)
                                                   {
                                                      §§push(this._data);
                                                      if(!(_loc2_ && _loc1_))
                                                      {
                                                         addr997:
                                                         §§push(§§pop().isEventGood);
                                                         if(_loc3_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(!_loc2_)
                                                               {
                                                                  §§push(this._data);
                                                                  if(!(_loc2_ && Boolean(this)))
                                                                  {
                                                                     §§push(§§pop().eventGFXId);
                                                                     if(!(_loc2_ && _loc1_))
                                                                     {
                                                                        §§push(§§pop().toString());
                                                                        if(_loc3_ || _loc3_)
                                                                        {
                                                                           addr162:
                                                                           §§pop().dynaSWFFileName = §§pop();
                                                                           if(_loc3_)
                                                                           {
                                                                              §§push(this.staticGood);
                                                                              if(_loc3_)
                                                                              {
                                                                              }
                                                                              addr926:
                                                                              §§pop().alpha = 0.5;
                                                                              if(!(_loc2_ && _loc3_))
                                                                              {
                                                                                 addr935:
                                                                                 §§push(this.staticGood);
                                                                                 if(!(_loc2_ && Boolean(this)))
                                                                                 {
                                                                                    §§push(this._data);
                                                                                    if(!(_loc2_ && Boolean(this)))
                                                                                    {
                                                                                       addr1061:
                                                                                       §§push(§§pop().isEventGood);
                                                                                       if(!_loc2_)
                                                                                       {
                                                                                          addr956:
                                                                                          if(§§pop())
                                                                                          {
                                                                                             addr1000:
                                                                                             if(!_loc2_)
                                                                                             {
                                                                                                §§push(this._data);
                                                                                                if(_loc3_)
                                                                                                {
                                                                                                   addr963:
                                                                                                   §§push(§§pop().eventGFXId);
                                                                                                   if(!_loc2_)
                                                                                                   {
                                                                                                      §§push(§§pop().toString());
                                                                                                      if(_loc2_ && _loc1_)
                                                                                                      {
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                                addr1002:
                                                                                                §§push(§§pop().eventGFXId);
                                                                                             }
                                                                                             §§goto(addr1002);
                                                                                             §§push(this._data);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             §§push(null);
                                                                                          }
                                                                                       }
                                                                                       §§pop().visible = §§pop();
                                                                                       if(!_loc2_)
                                                                                       {
                                                                                          addr1071:
                                                                                          this.staticTargetGood.visible = _loc1_ = false;
                                                                                          addr1074:
                                                                                          this.staticTargetGood.includeInLayout = _loc1_;
                                                                                          addr1073:
                                                                                          addr1072:
                                                                                          addr1070:
                                                                                          addr1069:
                                                                                          addr1068:
                                                                                          addr1066:
                                                                                          addr1064:
                                                                                          if(_loc2_ && _loc1_)
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr1084);
                                                                                       }
                                                                                       §§goto(addr1082);
                                                                                    }
                                                                                 }
                                                                              }
                                                                              addr1030:
                                                                              §§push(this.staticGood);
                                                                              if(!_loc2_)
                                                                              {
                                                                                 addr1041:
                                                                                 §§push("small_");
                                                                                 if(!_loc2_)
                                                                                 {
                                                                                    addr1037:
                                                                                    §§push(§§pop() + this._data.goodGFXId);
                                                                                 }
                                                                                 §§pop().dynaBmpSourceName = §§pop();
                                                                                 if(_loc2_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr1082);
                                                                              }
                                                                           }
                                                                        }
                                                                        addr978:
                                                                        §§pop().dynaSWFFileName = §§pop();
                                                                        if(_loc3_)
                                                                        {
                                                                           addr981:
                                                                           §§push(this.staticGood);
                                                                           if(!_loc2_)
                                                                           {
                                                                              addr985:
                                                                              §§push(this._data);
                                                                              if(_loc2_)
                                                                              {
                                                                              }
                                                                              §§goto(addr1002);
                                                                           }
                                                                        }
                                                                        §§goto(addr1082);
                                                                     }
                                                                     addr1003:
                                                                     §§push(§§pop().toString() + "_gui_popups_smallGoodIcons");
                                                                     if(_loc3_ || _loc3_)
                                                                     {
                                                                        addr1022:
                                                                        §§pop().dynaLibName = §§pop();
                                                                        if(!(_loc2_ && _loc3_))
                                                                        {
                                                                           §§goto(addr1030);
                                                                        }
                                                                        addr1082:
                                                                        this.setProgressBarLabelText();
                                                                        §§goto(addr1084);
                                                                     }
                                                                     §§goto(addr1041);
                                                                  }
                                                                  addr173:
                                                                  §§push(§§pop().isEventGood);
                                                                  if(_loc3_ || Boolean(this))
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc3_)
                                                                        {
                                                                           §§push(this._data);
                                                                           if(!(_loc2_ && _loc1_))
                                                                           {
                                                                              §§push(§§pop().eventGFXId);
                                                                              if(_loc2_)
                                                                              {
                                                                              }
                                                                              addr467:
                                                                              §§pop().alpha = §§pop();
                                                                              if(_loc3_)
                                                                              {
                                                                                 §§push(this.staticGood);
                                                                                 if(!(_loc2_ && _loc3_))
                                                                                 {
                                                                                    addr1048:
                                                                                    §§push(this.staticGood);
                                                                                    if(_loc3_ || _loc2_)
                                                                                    {
                                                                                       §§push(true);
                                                                                       if(_loc3_)
                                                                                       {
                                                                                          addr491:
                                                                                          §§push(§§pop());
                                                                                          if(_loc3_)
                                                                                          {
                                                                                             addr494:
                                                                                             _loc1_ = §§pop();
                                                                                             addr1051:
                                                                                             if(_loc3_)
                                                                                             {
                                                                                                §§pop().includeInLayout = §§pop();
                                                                                                if(_loc3_ || _loc2_)
                                                                                                {
                                                                                                   addr505:
                                                                                                   §§push(_loc1_);
                                                                                                   if(!(_loc2_ && _loc1_))
                                                                                                   {
                                                                                                      if(!_loc2_)
                                                                                                      {
                                                                                                         §§pop().visible = §§pop();
                                                                                                         if(_loc3_)
                                                                                                         {
                                                                                                            §§push(this.staticGood);
                                                                                                            if(_loc2_ && Boolean(this))
                                                                                                            {
                                                                                                            }
                                                                                                            §§goto(addr926);
                                                                                                         }
                                                                                                      }
                                                                                                      §§goto(addr956);
                                                                                                   }
                                                                                                   addr1053:
                                                                                                   §§goto(addr1061);
                                                                                                }
                                                                                                addr1052:
                                                                                                §§goto(addr1053);
                                                                                                §§push(_loc1_);
                                                                                             }
                                                                                             §§pop().includeInLayout = §§pop();
                                                                                             §§goto(addr1052);
                                                                                          }
                                                                                          addr1050:
                                                                                          _loc1_ = §§pop();
                                                                                          §§goto(addr1051);
                                                                                       }
                                                                                       addr1049:
                                                                                       §§goto(addr1050);
                                                                                       §§push(§§pop());
                                                                                    }
                                                                                    §§goto(addr1049);
                                                                                    §§push(true);
                                                                                 }
                                                                                 §§push("gui_ui_questSide");
                                                                                 if(_loc3_)
                                                                                 {
                                                                                    addr531:
                                                                                    §§pop().dynaLibName = §§pop();
                                                                                    if(_loc3_ || _loc2_)
                                                                                    {
                                                                                       §§push(this.staticGood);
                                                                                       if(_loc3_)
                                                                                       {
                                                                                          §§push("quest51006");
                                                                                          if(_loc3_)
                                                                                          {
                                                                                             addr553:
                                                                                             §§pop().dynaBmpSourceName = §§pop();
                                                                                             if(_loc3_ || Boolean(this))
                                                                                             {
                                                                                                this.staticTargetGoodGroup.toolTip = LocaUtils.getString(String("rcl.citysquare.popup.tooltips"),String("rcl.citysquare.popup.tooltips.fullbox"));
                                                                                                if(_loc2_)
                                                                                                {
                                                                                                }
                                                                                                §§goto(addr935);
                                                                                             }
                                                                                             addr897:
                                                                                             this.movingGoodGroup.includeInLayout = _loc1_ = true;
                                                                                             this.movingGoodGroup.visible = _loc1_;
                                                                                             if(!_loc2_)
                                                                                             {
                                                                                                addr910:
                                                                                                §§push(this.eventStepProgressBarLabel);
                                                                                             }
                                                                                             §§push(this.staticGood);
                                                                                             if(_loc3_)
                                                                                             {
                                                                                                §§goto(addr926);
                                                                                             }
                                                                                             §§goto(addr1000);
                                                                                          }
                                                                                          §§goto(addr1041);
                                                                                       }
                                                                                       §§goto(addr985);
                                                                                    }
                                                                                    addr804:
                                                                                    §§goto(addr1061);
                                                                                 }
                                                                              }
                                                                              §§goto(addr1084);
                                                                           }
                                                                           §§goto(addr963);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push("gui_popups_smallGoodIcons");
                                                                        if(_loc3_)
                                                                        {
                                                                           addr210:
                                                                           §§pop().dynaLibName = §§pop();
                                                                           if(_loc2_ && _loc3_)
                                                                           {
                                                                           }
                                                                           §§push(this.staticTargetGood);
                                                                           if(!(_loc2_ && _loc2_))
                                                                           {
                                                                              addr634:
                                                                              addr633:
                                                                              §§push(this._data.eventGFXId.toString() + "_gui_popups_smallGoodIcons");
                                                                              if(!_loc2_)
                                                                              {
                                                                                 §§pop().dynaLibName = §§pop();
                                                                                 if(_loc3_)
                                                                                 {
                                                                                    §§push(this.staticTargetGood);
                                                                                    if(_loc3_ || Boolean(this))
                                                                                    {
                                                                                       addr745:
                                                                                       §§push("small_");
                                                                                       if(_loc3_ || Boolean(this))
                                                                                       {
                                                                                          §§push(this._data);
                                                                                          if(_loc3_ || _loc1_)
                                                                                          {
                                                                                             §§push(§§pop().goodGFXId);
                                                                                             if(_loc3_)
                                                                                             {
                                                                                                §§push(§§pop() + §§pop());
                                                                                                if(!(_loc2_ && _loc3_))
                                                                                                {
                                                                                                   §§pop().dynaBmpSourceName = §§pop();
                                                                                                   if(_loc2_ && _loc3_)
                                                                                                   {
                                                                                                   }
                                                                                                   §§goto(addr1084);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr747);
                                                                                          }
                                                                                          addr746:
                                                                                          addr747:
                                                                                          §§pop().dynaBmpSourceName = §§pop();
                                                                                          if(!(_loc3_ || _loc3_))
                                                                                          {
                                                                                             addr854:
                                                                                             this._animationTween = TweenMax.to(this,1,{
                                                                                                "barPercentWidth":Math.floor(this._progress * 100),
                                                                                                "onComplete":this.animationComplete,
                                                                                                "onUpdate":this.onAnimationUpdate,
                                                                                                "ease":Expo.easeOut
                                                                                             });
                                                                                             if(_loc3_ || _loc1_)
                                                                                             {
                                                                                                addr884:
                                                                                                this.barTint.visible = _loc1_ = true;
                                                                                                this.bar.visible = _loc1_;
                                                                                                if(!_loc2_)
                                                                                                {
                                                                                                   §§goto(addr897);
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          addr1084:
                                                                                          return;
                                                                                          §§push(§§pop() + §§pop());
                                                                                       }
                                                                                       §§goto(addr746);
                                                                                       §§push(§§pop().goodGFXId);
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       addr710:
                                                                                       §§push("gui_popups_smallGoodIcons");
                                                                                       if(_loc3_ || _loc2_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    addr743:
                                                                                    §§goto(addr745);
                                                                                    §§push(this._data);
                                                                                 }
                                                                                 §§goto(addr910);
                                                                              }
                                                                              §§pop().dynaLibName = §§pop();
                                                                              if(!(_loc2_ && Boolean(this)))
                                                                              {
                                                                                 §§push(this.staticTargetGood);
                                                                                 if(_loc3_ || _loc3_)
                                                                                 {
                                                                                    addr735:
                                                                                    §§push("small_");
                                                                                    if(_loc3_ || _loc1_)
                                                                                    {
                                                                                       §§goto(addr743);
                                                                                    }
                                                                                    §§goto(addr747);
                                                                                 }
                                                                                 addr759:
                                                                                 §§push(this.staticTargetGood);
                                                                                 if(!(_loc2_ && _loc2_))
                                                                                 {
                                                                                    addr768:
                                                                                    §§push(true);
                                                                                    if(!(_loc2_ && _loc2_))
                                                                                    {
                                                                                       addr776:
                                                                                       §§push(§§pop());
                                                                                       if(!_loc2_)
                                                                                       {
                                                                                          _loc1_ = §§pop();
                                                                                          if(!(_loc2_ && _loc3_))
                                                                                          {
                                                                                             addr787:
                                                                                             §§pop().visible = §§pop();
                                                                                             if(_loc3_)
                                                                                             {
                                                                                                addr790:
                                                                                                §§push(_loc1_);
                                                                                                if(_loc3_)
                                                                                                {
                                                                                                   if(_loc3_ || _loc2_)
                                                                                                   {
                                                                                                      addr801:
                                                                                                      §§pop().includeInLayout = §§pop();
                                                                                                      if(!_loc2_)
                                                                                                      {
                                                                                                         §§goto(addr804);
                                                                                                      }
                                                                                                      §§goto(addr1061);
                                                                                                   }
                                                                                                   §§goto(addr1074);
                                                                                                }
                                                                                                §§goto(addr1073);
                                                                                             }
                                                                                             §§goto(addr1072);
                                                                                          }
                                                                                          §§goto(addr1071);
                                                                                       }
                                                                                       §§goto(addr1070);
                                                                                    }
                                                                                    §§goto(addr1069);
                                                                                 }
                                                                                 §§goto(addr1068);
                                                                              }
                                                                              §§goto(addr884);
                                                                           }
                                                                           §§goto(addr1066);
                                                                        }
                                                                     }
                                                                     §§goto(addr1037);
                                                                  }
                                                                  §§pop().visible = §§pop();
                                                                  if(!(_loc2_ && _loc3_))
                                                                  {
                                                                     §§push(this.staticTargetGood);
                                                                     if(_loc3_ || Boolean(this))
                                                                     {
                                                                        §§push(this.staticTargetGood);
                                                                        if(_loc3_ || _loc1_)
                                                                        {
                                                                           §§push(false);
                                                                           if(_loc3_ || _loc3_)
                                                                           {
                                                                              §§push(§§pop());
                                                                              if(_loc3_)
                                                                              {
                                                                                 _loc1_ = §§pop();
                                                                                 if(!_loc2_)
                                                                                 {
                                                                                    §§pop().visible = §§pop();
                                                                                    if(_loc3_ || Boolean(this))
                                                                                    {
                                                                                       §§push(_loc1_);
                                                                                       if(_loc3_)
                                                                                       {
                                                                                          if(!(_loc2_ && _loc2_))
                                                                                          {
                                                                                             §§pop().includeInLayout = §§pop();
                                                                                             if(_loc3_)
                                                                                             {
                                                                                             }
                                                                                             §§goto(addr1061);
                                                                                          }
                                                                                          §§goto(addr801);
                                                                                       }
                                                                                       §§goto(addr1071);
                                                                                    }
                                                                                    §§goto(addr790);
                                                                                 }
                                                                                 §§goto(addr787);
                                                                              }
                                                                              §§goto(addr1071);
                                                                           }
                                                                           §§goto(addr776);
                                                                        }
                                                                        §§goto(addr768);
                                                                     }
                                                                     §§goto(addr1071);
                                                                  }
                                                               }
                                                               §§push(this._data);
                                                               if(!_loc2_)
                                                               {
                                                                  §§goto(addr173);
                                                               }
                                                               §§goto(addr1002);
                                                            }
                                                            else
                                                            {
                                                               §§push(null);
                                                               if(_loc3_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(_loc3_)
                                                                  {
                                                                     §§goto(addr162);
                                                                  }
                                                                  §§goto(addr978);
                                                               }
                                                            }
                                                            §§goto(addr978);
                                                            §§push(§§pop());
                                                         }
                                                         if(§§pop())
                                                         {
                                                            if(!_loc2_)
                                                            {
                                                               §§goto(addr1000);
                                                            }
                                                            §§goto(addr1041);
                                                         }
                                                         else
                                                         {
                                                            §§push("gui_popups_smallGoodIcons");
                                                            if(!(_loc2_ && Boolean(this)))
                                                            {
                                                               §§goto(addr1022);
                                                            }
                                                         }
                                                         §§goto(addr1041);
                                                      }
                                                      §§push(§§pop().isEventGood);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§goto(addr997);
                                                      }
                                                      §§goto(addr1061);
                                                   }
                                                   addr1046:
                                                   §§goto(addr1048);
                                                   §§push(this.staticGood);
                                                }
                                                §§push(this.staticGood);
                                                if(_loc3_ || _loc1_)
                                                {
                                                   §§push("small_");
                                                   if(!_loc2_)
                                                   {
                                                      §§push(this._data);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§push(§§pop().goodGFXId);
                                                         if(!(_loc2_ && Boolean(this)))
                                                         {
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc3_ || _loc3_)
                                                            {
                                                               addr255:
                                                               §§pop().dynaBmpSourceName = §§pop();
                                                               if(_loc3_ || _loc3_)
                                                               {
                                                                  §§push(this.staticGood);
                                                                  if(_loc3_)
                                                                  {
                                                                     §§push(this.staticGood);
                                                                     if(_loc3_ || _loc2_)
                                                                     {
                                                                        §§push(true);
                                                                        if(!(_loc2_ && _loc3_))
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(!_loc2_)
                                                                           {
                                                                              _loc1_ = §§pop();
                                                                              if(_loc3_ || Boolean(this))
                                                                              {
                                                                                 §§pop().includeInLayout = §§pop();
                                                                                 if(!(_loc2_ && Boolean(this)))
                                                                                 {
                                                                                    §§push(_loc1_);
                                                                                    if(!_loc2_)
                                                                                    {
                                                                                       if(_loc3_ || _loc2_)
                                                                                       {
                                                                                          §§goto(addr173);
                                                                                       }
                                                                                       §§goto(addr997);
                                                                                    }
                                                                                    §§goto(addr1053);
                                                                                 }
                                                                                 §§goto(addr505);
                                                                              }
                                                                              §§goto(addr1051);
                                                                           }
                                                                           §§goto(addr494);
                                                                        }
                                                                        §§goto(addr491);
                                                                     }
                                                                     §§goto(addr1048);
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr531);
                                                         }
                                                      }
                                                      §§goto(addr1037);
                                                   }
                                                   §§goto(addr553);
                                                }
                                                §§goto(addr1048);
                                             }
                                             §§push(§§pop().toString() + "_gui_popups_smallGoodIcons");
                                             if(!(_loc2_ && _loc3_))
                                             {
                                                §§goto(addr210);
                                             }
                                             §§goto(addr255);
                                          }
                                          addr459:
                                          §§push(1);
                                          if(!(_loc2_ && _loc3_))
                                          {
                                             §§goto(addr467);
                                          }
                                          §§goto(addr1003);
                                       }
                                       addr420:
                                       this.movingGoodGroup.includeInLayout = _loc1_ = false;
                                       this.movingGoodGroup.visible = _loc1_;
                                       if(_loc3_)
                                       {
                                          this.bar.visible = true;
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             this.barTint.visible = true;
                                             if(_loc3_)
                                             {
                                             }
                                             §§goto(addr1064);
                                          }
                                          addr701:
                                          §§push(this.staticTargetGood);
                                          if(_loc3_ || Boolean(this))
                                          {
                                             §§goto(addr710);
                                          }
                                          §§goto(addr735);
                                       }
                                    }
                                    §§push(this.staticTargetGood);
                                    if(_loc3_)
                                    {
                                       §§goto(addr759);
                                    }
                                    §§goto(addr1071);
                                 }
                              }
                              else
                              {
                                 addr409:
                                 §§push(4302010);
                                 if(_loc3_)
                                 {
                                    §§pop().setStyle(§§pop(),§§pop());
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§goto(addr420);
                                    }
                                    §§goto(addr1071);
                                 }
                              }
                              addr914:
                              §§pop().setStyle(§§pop(),§§pop());
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr553);
                              }
                              §§goto(addr1071);
                           }
                           addr913:
                           §§goto(addr914);
                           §§push("color");
                           §§push(8092539);
                        }
                        §§push(this._data.isEventGood);
                        if(!(_loc2_ && _loc3_))
                        {
                           if(§§pop())
                           {
                              if(_loc3_ || _loc3_)
                              {
                                 addr592:
                                 §§push(this.staticTargetGood);
                                 if(!_loc2_)
                                 {
                                    §§push(this._data);
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§push(§§pop().eventGFXId);
                                       if(_loc3_ || _loc1_)
                                       {
                                          §§pop().dynaSWFFileName = §§pop().toString();
                                          if(_loc3_ || _loc3_)
                                          {
                                             §§goto(addr210);
                                          }
                                       }
                                       §§goto(addr634);
                                    }
                                    §§goto(addr633);
                                 }
                                 §§goto(addr745);
                              }
                              §§goto(addr926);
                           }
                           else
                           {
                              §§push(this.staticTargetGood);
                              if(!_loc2_)
                              {
                                 §§pop().dynaSWFFileName = null;
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§goto(addr701);
                                 }
                                 §§goto(addr981);
                              }
                           }
                           §§goto(addr1071);
                        }
                        §§goto(addr884);
                     }
                     §§goto(addr1046);
                     §§push(this.staticGood);
                  }
                  else
                  {
                     §§push(this._progress);
                  }
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        this._animationIsPlaying = true;
                        if(!_loc2_)
                        {
                           §§goto(addr854);
                        }
                        §§goto(addr553);
                     }
                     §§goto(addr910);
                  }
                  §§goto(addr884);
               }
               addr380:
               if(§§pop() == §§pop())
               {
                  if(_loc3_)
                  {
                     this.barPercentWidth = 100;
                     if(_loc3_ || _loc3_)
                     {
                        this.onAnimationUpdate();
                        if(_loc3_ || _loc1_)
                        {
                           §§push(this.eventStepProgressBarLabel);
                           if(!_loc2_)
                           {
                              §§push("color");
                              if(_loc3_)
                              {
                                 §§goto(addr409);
                              }
                           }
                           §§goto(addr913);
                        }
                        §§goto(addr926);
                     }
                     §§goto(addr592);
                  }
                  §§goto(addr420);
               }
               else
               {
                  §§push(this._animationIsPlaying);
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(!§§pop());
                     if(!(_loc2_ && Boolean(this)))
                     {
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              §§pop();
                              if(_loc3_)
                              {
                                 §§push(Math.floor(this._progress * 100) == this.barPercentWidth);
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§push(!§§pop());
                                 }
                              }
                              §§goto(addr981);
                           }
                        }
                     }
                  }
               }
               §§goto(addr846);
            }
            §§goto(addr380);
            §§push(1);
         }
         §§push(this.staticGood);
         if(_loc3_ || _loc3_)
         {
            §§goto(addr459);
         }
         §§goto(addr1000);
      }
      
      private function setProgressBarLabelText() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._progressText == "")
            {
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr90);
            }
            addr85:
            this.eventStepProgressBarLabel.text = this._progressText;
            §§goto(addr90);
         }
         this._progressText = LocaUtils.getString(String("rcl.citysquare.popup.runningevent"),String("rcl.citysquare.popup.runningevent.goodamountseperator"));
         if(_loc1_ || _loc1_)
         {
            this._progressText = StringUtil.substitute(this._progressText,LocaUtils.getThousendSeperatedNumber(this._data.currentValue),LocaUtils.getThousendSeperatedNumber(this._data.maxValue));
            if(_loc2_ && Boolean(this))
            {
            }
            addr90:
            return;
         }
         §§goto(addr85);
      }
      
      private function setProgressBarUpsellPriceText() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this._upsellText == "")
            {
               if(_loc2_)
               {
                  this._upsellText = this._data.upsellingPrice.toString();
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            this.eventStepProgressBarLabel.text = this._upsellText;
         }
      }
      
      private function onAnimationUpdate() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.barTint.percentWidth = this.barPercentWidth;
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr44);
         }
         this.bar.percentWidth = this.barPercentWidth;
         addr44:
      }
      
      private function getMovingGoodPadding() : Number
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = NaN;
         if(_loc3_)
         {
            §§push(this.barEnd);
            if(!_loc2_)
            {
               §§goto(addr162);
            }
            §§push(§§pop().x + (this.barEnd.width - this.movingGood.width / 2));
            if(_loc3_)
            {
               _loc1_ = §§pop();
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr121);
            }
            addr144:
            §§push(§§pop());
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr152);
            }
            §§goto(addr161);
         }
         §§push(_loc1_);
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(§§pop() < 60)
            {
               if(_loc3_)
               {
                  addr121:
                  §§push(60);
                  if(!_loc2_)
                  {
                     §§push(§§pop() - this.movingGood.width / 2);
                     if(_loc3_ || _loc3_)
                     {
                     }
                     addr152:
                     _loc1_ = §§pop();
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        §§goto(addr161);
                     }
                     else
                     {
                        §§goto(addr162);
                     }
                  }
                  addr162:
                  §§push(§§pop().width == 0);
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§push(!§§pop());
                     if(!(_loc2_ && _loc3_))
                     {
                        if(§§pop())
                        {
                           if(!(_loc2_ && _loc3_))
                           {
                              §§pop();
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 §§push(this.movingGood.width == 0);
                                 if(_loc2_ && _loc3_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     §§push(!§§pop());
                  }
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        §§push(this.barEnd);
                     }
                  }
                  return 0;
               }
            }
            addr161:
            return _loc1_;
         }
         §§goto(addr144);
      }
      
      private function setNewPadding() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.movingGoodGroup.paddingLeft = this.getMovingGoodPadding();
         }
      }
      
      private function get progress() : Number
      {
         return this._data.currentValue / this._data.maxValue;
      }
      
      private function onUpsellClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._data.upsellingAffordable)
            {
               if(!_loc2_)
               {
                  this.upsellButton.enabled = false;
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
               addr55:
            }
            else
            {
               dispatchEvent(new Event(OPEN_PAYMENT,true,true));
            }
            §§goto(addr63);
         }
         dispatchEvent(new Event(UPSELL_GOOD,true,true));
         if(_loc1_)
         {
            §§goto(addr55);
         }
         addr63:
      }
      
      private function onUpsellRollOver() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._animationIsPlaying)
            {
               if(_loc2_)
               {
                  this._animationIsPlaying = false;
                  if(!(_loc3_ && _loc2_))
                  {
                     this._animationTween.kill();
                     if(_loc3_ && _loc1_)
                     {
                     }
                  }
                  this.updateBar();
                  addr57:
                  if(_loc2_)
                  {
                     addr68:
                     this.setProgressBarUpsellPriceText();
                     if(!(_loc3_ && _loc1_))
                     {
                        this.rcIcon.visible = this.rcIcon.includeInLayout = true;
                     }
                  }
               }
            }
            this._progress = 1;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr57);
            }
            §§goto(addr68);
         }
      }
      
      private function onUpsellRollOut() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(this._animationIsPlaying)
            {
               if(_loc3_)
               {
                  this._animationIsPlaying = false;
                  if(!_loc2_)
                  {
                     this._animationTween.kill();
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr61:
               this.updateBar();
               if(!_loc2_)
               {
                  this.setProgressBarLabelText();
                  if(_loc3_)
                  {
                     this.rcIcon.visible = this.rcIcon.includeInLayout = false;
                  }
               }
            }
            this._progress = this.progress;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr61);
            }
         }
      }
      
      public function set data(param1:ChallengeBarVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._upsellText = "";
                  if(_loc3_)
                  {
                  }
               }
               addr68:
               this._dataIsDirty = true;
               if(_loc3_)
               {
                  addr73:
                  this.commitProperties();
               }
            }
            §§goto(addr75);
         }
         this._progressText = "";
         if(!(_loc2_ && Boolean(param1)))
         {
            this._data = param1;
            if(!_loc2_)
            {
               §§goto(addr68);
            }
            §§goto(addr73);
         }
         addr75:
      }
      
      public function get data() : ChallengeBarVo
      {
         return this._data;
      }
      
      private function _ChallengeBarComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.gap = 40;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._ChallengeBarComponent_Group2_i(),this._ChallengeBarComponent_DynamicPlusButton1_i()];
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr82:
                     _loc1_.document = this;
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr82);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._ChallengeBarComponent_HGroup2_c(),this._ChallengeBarComponent_HGroup3_i(),this._ChallengeBarComponent_HGroup4_i(),this._ChallengeBarComponent_BriskImageDynaLib10_c(),this._ChallengeBarComponent_Group3_c(),this._ChallengeBarComponent_Group4_i(),this._ChallengeBarComponent_HGroup5_c(),this._ChallengeBarComponent_HGroup6_i()];
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.id = "mainGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr106);
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr100);
         }
         this.mainGroup = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            addr100:
            BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
            §§goto(addr106);
         }
         addr106:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
            }
            §§goto(addr75);
         }
         _loc1_.verticalCenter = 0;
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._ChallengeBarComponent_BriskImageDynaLib1_c(),this._ChallengeBarComponent_BriskImageDynaLib2_c(),this._ChallengeBarComponent_BriskImageDynaLib3_c()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr75);
            }
         }
         addr75:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "citysquare_bgbar_left";
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr58);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "citysquare_bgbar_middle";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ || _loc3_)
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
            }
            §§goto(addr76);
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "citysquare_bgbar_right";
               if(_loc2_ || Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.paddingLeft = 2;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr115);
            }
            _loc1_.paddingRight = 2;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._ChallengeBarComponent_BriskImageDynaLib4_c(),this._ChallengeBarComponent_BriskImageDynaLib5_c(),this._ChallengeBarComponent_BriskImageDynaLib6_i()];
               if(!_loc2_)
               {
                  _loc1_.id = "bar";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr115);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr115);
            }
            §§goto(addr110);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr110:
            this.bar = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr115);
         }
         addr115:
         BindingManager.executeBindings(this,"bar",this.bar);
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "citysquare_bar_left";
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr62);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr70);
         }
         _loc1_.dynaBmpSourceName = "citysquare_bar_middle";
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr70);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_)
         {
            _loc1_.addEventListener("sizeChanged",this.___ChallengeBarComponent_BriskImageDynaLib5_sizeChanged);
            if(!_loc3_)
            {
               §§goto(addr70);
            }
            §§goto(addr75);
         }
         addr70:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr75:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      public function ___ChallengeBarComponent_BriskImageDynaLib5_sizeChanged(param1:BriskImageDynaLibEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.setNewPadding();
         }
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "citysquare_bar_right";
               if(!_loc3_)
               {
                  _loc1_.id = "barEnd";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr79);
         }
         this.barEnd = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"barEnd",this.barEnd);
         }
         addr79:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
               }
            }
            §§goto(addr100);
         }
         _loc1_.paddingLeft = 2;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.paddingRight = 2;
            if(_loc3_)
            {
            }
            §§goto(addr105);
         }
         _loc1_.blendMode = "overlay";
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._ChallengeBarComponent_BriskImageDynaLib7_c(),this._ChallengeBarComponent_BriskImageDynaLib8_c(),this._ChallengeBarComponent_BriskImageDynaLib9_c()];
            if(_loc3_ || _loc3_)
            {
            }
            addr83:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr100);
               }
               addr100:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr105:
                  this.barTint = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr121);
               }
               BindingManager.executeBindings(this,"barTint",this.barTint);
               addr121:
               return _loc1_;
            }
            §§goto(addr105);
         }
         _loc1_.id = "barTint";
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr83);
         }
         §§goto(addr105);
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "citysquare_bar_left";
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr63);
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "citysquare_bar_middle";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
               }
            }
            addr73:
            _loc1_.document = this;
            §§goto(addr76);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "citysquare_bar_right";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "citysquare_bar_divider";
               if(!_loc3_)
               {
                  _loc1_.alpha = 0.5;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr86);
               }
               _loc1_.horizontalCenter = 0;
               §§goto(addr56);
            }
            _loc1_.verticalCenter = 0;
            if(_loc2_)
            {
            }
            §§goto(addr56);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr56:
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               _loc1_.document = this;
               §§goto(addr86);
            }
         }
         addr86:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.left = 0;
            if(_loc2_)
            {
            }
            addr68:
            _loc1_.document = this;
            §§goto(addr71);
         }
         _loc1_.bottom = 0;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._ChallengeBarComponent_BriskImageDynaLib11_i(),this._ChallengeBarComponent_BriskImageDynaLib12_i()];
            if(_loc3_ || _loc3_)
            {
            }
            addr71:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr68);
            }
         }
         §§goto(addr68);
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib11_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "ressource_cardboard_mini";
               if(_loc2_)
               {
               }
            }
            addr84:
            BindingManager.executeBindings(this,"goodBg",this.goodBg);
            §§goto(addr90);
         }
         _loc1_.id = "goodBg";
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
               addr90:
               return _loc1_;
            }
            addr74:
            this.goodBg = _loc1_;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr74);
         }
         §§goto(addr84);
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib12_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.id = "staticGood";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr63);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr63);
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr63);
            }
         }
         BindingManager.executeBindings(this,"staticGood",this.staticGood);
         addr63:
         this.staticGood = _loc1_;
         if(_loc3_ && _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_Group4_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.bottom = 3;
            if(_loc2_)
            {
               _loc1_.right = -35;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._ChallengeBarComponent_BriskImageDynaLib13_c(),this._ChallengeBarComponent_BriskImageDynaLib14_i(),this._ChallengeBarComponent_BriskImageDynaLib15_c()];
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "staticTargetGoodGroup";
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr89:
                     this.staticTargetGoodGroup = _loc1_;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr105);
            }
            BindingManager.executeBindings(this,"staticTargetGoodGroup",this.staticTargetGoodGroup);
            §§goto(addr105);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               addr105:
               return _loc1_;
            }
         }
         §§goto(addr89);
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib13_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "donebox_back";
               if(_loc3_)
               {
               }
               §§goto(addr82);
            }
         }
         _loc1_.left = -3;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.top = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr82);
            }
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib14_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ && _loc3_)
               {
               }
            }
            _loc1_.dynaLibName = "gui_popups_smallGoodIcons";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            addr93:
            BindingManager.executeBindings(this,"staticTargetGood",this.staticTargetGood);
            §§goto(addr99);
         }
         _loc1_.id = "staticTargetGood";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  addr99:
                  return _loc1_;
               }
            }
         }
         this.staticTargetGood = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr93);
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib15_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_)
            {
            }
            §§goto(addr71);
         }
         _loc1_.dynaBmpSourceName = "donebox_front";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.left = -6;
            if(_loc2_)
            {
               _loc1_.top = 12;
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 30;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.height = 30;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            _loc1_.paddingBottom = 22;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._ChallengeBarComponent_LocaLabel1_i(),this._ChallengeBarComponent_BriskImageDynaLib16_i()];
               if(_loc2_)
               {
               }
               §§goto(addr101);
            }
            §§goto(addr98);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               addr98:
               _loc1_.document = this;
               §§goto(addr101);
            }
         }
         addr101:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.text = "dev : 0/0";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.styleName = "depositPlayerstockLabel";
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.id = "eventStepProgressBarLabel";
                     if(_loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  addr88:
                  this.eventStepProgressBarLabel = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr88);
               }
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"eventStepProgressBarLabel",this.eventStepProgressBarLabel);
         addr104:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib16_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "rc_icon_small";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.includeInLayout = false;
                  if(!_loc3_)
                  {
                     _loc1_.visible = false;
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.id = "rcIcon";
                        if(!_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                        }
                     }
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr99);
            }
            this.rcIcon = _loc1_;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr99);
         }
         BindingManager.executeBindings(this,"rcIcon",this.rcIcon);
         addr99:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_HGroup6_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._ChallengeBarComponent_BriskImageDynaLib17_i()];
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.id = "movingGoodGroup";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr91);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr91);
            }
            this.movingGoodGroup = _loc1_;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr91);
         }
         BindingManager.executeBindings(this,"movingGoodGroup",this.movingGoodGroup);
         addr91:
         return _loc1_;
      }
      
      private function _ChallengeBarComponent_BriskImageDynaLib17_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_smallGoodIcons";
            if(!_loc3_)
            {
               _loc1_.addEventListener("sizeChanged",this.__movingGood_sizeChanged);
               if(!_loc3_)
               {
                  _loc1_.id = "movingGood";
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr70:
                     this.movingGood = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr81);
               }
               BindingManager.executeBindings(this,"movingGood",this.movingGood);
               §§goto(addr81);
            }
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr70);
         }
         addr81:
         return _loc1_;
      }
      
      public function __movingGood_sizeChanged(param1:BriskImageDynaLibEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.setNewPadding();
         }
      }
      
      private function _ChallengeBarComponent_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 40;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.iconLibName = "gui_resources_icons";
               if(!_loc2_)
               {
                  _loc1_.iconImageName = "dd_button_icon";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr77);
               }
            }
            _loc1_.right = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.showSparkle = false;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.useConfirmation = true;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr151);
               }
            }
            §§goto(addr77);
         }
         _loc1_.id = "upsellButton";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  addr77:
                  _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
                  if(!_loc2_)
                  {
                     _loc1_.addEventListener("click",this.__upsellButton_click);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.addEventListener("rollOver",this.__upsellButton_rollOver);
                        if(_loc3_)
                        {
                           _loc1_.addEventListener("rollOut",this.__upsellButton_rollOut);
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                        }
                        §§goto(addr157);
                     }
                     §§goto(addr151);
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr141:
                     this.upsellButton = _loc1_;
                     if(_loc3_ || _loc3_)
                     {
                        addr151:
                        BindingManager.executeBindings(this,"upsellButton",this.upsellButton);
                        §§goto(addr157);
                     }
                  }
                  §§goto(addr157);
               }
               addr157:
               return _loc1_;
            }
         }
         §§goto(addr141);
      }
      
      public function __upsellButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.onUpsellClick();
         }
      }
      
      public function __upsellButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.onUpsellRollOver();
         }
      }
      
      public function __upsellButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.onUpsellRollOut();
         }
      }
      
      public function ___ChallengeBarComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _ChallengeBarComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_ || _loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!(_loc3_ && _loc3_))
            {
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc3_)
                  {
                     §§pop()[0] = new Binding(this,function():Number
                     {
                        return this.width - 50;
                     },null,"mainGroup.width");
                  }
                  §§goto(addr65);
               }
            }
            §§push(§§newactivation());
         }
         addr65:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get bar() : HGroup
      {
         return this._97299bar;
      }
      
      public function set bar(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._97299bar;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._97299bar = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bar",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get barEnd() : BriskImageDynaLib
      {
         return this._1396262968barEnd;
      }
      
      public function set barEnd(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1396262968barEnd;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1396262968barEnd = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"barEnd",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get barTint() : HGroup
      {
         return this._334036562barTint;
      }
      
      public function set barTint(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._334036562barTint;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"barTint",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._334036562barTint = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get eventStepProgressBarLabel() : LocaLabel
      {
         return this._1089021804eventStepProgressBarLabel;
      }
      
      public function set eventStepProgressBarLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1089021804eventStepProgressBarLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1089021804eventStepProgressBarLabel = param1;
                  if(_loc4_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventStepProgressBarLabel",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get goodBg() : BriskImageDynaLib
      {
         return this._1240248862goodBg;
      }
      
      public function set goodBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1240248862goodBg;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodBg",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1240248862goodBg = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            addr67:
            return;
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : Group
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._273241018mainGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._273241018mainGroup = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
               }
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
      public function get movingGood() : BriskImageDynaLib
      {
         return this._1565735381movingGood;
      }
      
      public function set movingGood(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1565735381movingGood;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1565735381movingGood = param1;
                  if(_loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"movingGood",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get movingGoodGroup() : HGroup
      {
         return this._1440572180movingGoodGroup;
      }
      
      public function set movingGoodGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1440572180movingGoodGroup;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"movingGoodGroup",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1440572180movingGoodGroup = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get rcIcon() : BriskImageDynaLib
      {
         return this._937542070rcIcon;
      }
      
      public function set rcIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._937542070rcIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._937542070rcIcon = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rcIcon",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get staticGood() : BriskImageDynaLib
      {
         return this._110699445staticGood;
      }
      
      public function set staticGood(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._110699445staticGood;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._110699445staticGood = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"staticGood",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get staticTargetGood() : BriskImageDynaLib
      {
         return this._74854140staticTargetGood;
      }
      
      public function set staticTargetGood(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._74854140staticTargetGood;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._74854140staticTargetGood = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"staticTargetGood",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get staticTargetGoodGroup() : Group
      {
         return this._2040933149staticTargetGoodGroup;
      }
      
      public function set staticTargetGoodGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2040933149staticTargetGoodGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"staticTargetGoodGroup",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._2040933149staticTargetGoodGroup = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get upsellButton() : DynamicPlusButton
      {
         return this._2141414911upsellButton;
      }
      
      public function set upsellButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2141414911upsellButton;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2141414911upsellButton = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"upsellButton",_loc2_,param1));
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
   }
}

