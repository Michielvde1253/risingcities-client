package net.bigpoint.cityrama.view.miniLayer.ui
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
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.miniLayer.vo.ImprovementReplacementMiniLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.miniLayer.ImprovementReplacementMiniLayerMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ImprovementReplacementMiniLayer extends MiniLayerWindow implements IBindingClient
   {
      public static const RENEW_IMPROVEMENT:String = "RENEW_IMPROVEMENT";
      
      public static const KEEP_IMPROVEMENT:String = "KEEP_IMPROVEMENT";
      
      public static const OPEN_TREASURY:String = "OPEN_TREASURY";
      
      public static const OLD_IMPRO_OVER:String = "OLD_IMPRO_OVER";
      
      public static const NEW_IMPRO_OVER:String = "NEW_IMPRO_OVER";
      
      public static const IMPRO_OUT:String = "IMPRO_OUT";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         RENEW_IMPROVEMENT = "RENEW_IMPROVEMENT";
         if(_loc2_ || ImprovementReplacementMiniLayer)
         {
         }
         §§goto(addr53);
      }
      
      public static const REPLACE_IMPROVEMENT:String = "REPLACE_IMPROVEMENT";
      
      if(!_loc1_)
      {
         KEEP_IMPROVEMENT = "KEEP_IMPROVEMENT";
         if(!_loc1_)
         {
            OPEN_TREASURY = "OPEN_TREASURY";
            if(!(_loc1_ && ImprovementReplacementMiniLayer))
            {
               addr53:
               OLD_IMPRO_OVER = "OLD_IMPRO_OVER";
               if(!(_loc1_ && _loc2_))
               {
                  addr63:
                  NEW_IMPRO_OVER = "NEW_IMPRO_OVER";
                  if(_loc1_)
                  {
                  }
                  §§goto(addr97);
               }
               IMPRO_OUT = "IMPRO_OUT";
               if(!_loc1_)
               {
                  addr80:
                  _skinParts = {
                     "moveArea":false,
                     "sparkle":false,
                     "closeButton":false,
                     "controlBarGroup":false,
                     "attentionSign":false,
                     "contentGroup":false,
                     "titleDisplay":false
                  };
               }
               addr97:
               return;
            }
         }
         §§goto(addr80);
      }
      §§goto(addr63);
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1632457241leftButton:MultistateButton;
      
      private var _305571606newImprovement:BriskImageDynaLib;
      
      private var _1784902884newImprovementBackground:BriskImageDynaLib;
      
      private var _36962861newImprovementBadge:BriskImageDynaLib;
      
      private var _42097929newImprovementGroup:Group;
      
      private var _411412433oldImprovement:BriskImageDynaLib;
      
      private var _1909676733oldImprovementBackground:BriskImageDynaLib;
      
      private var _859838644oldImprovementBadge:BriskImageDynaLib;
      
      private var _864973712oldImprovementGroup:Group;
      
      private var _580382470replaceButton:MultistateButton;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementReplacementMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ImprovementReplacementMiniLayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || Boolean(this))
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc3_ && Boolean(this)))
               {
                  addr121:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[2] = [];
                  if(!(_loc3_ && _loc2_))
                  {
                     addr179:
                     §§push(§§newactivation());
                     if(_loc4_ || Boolean(this))
                     {
                        §§pop().§§slot[3] = this;
                        if(_loc4_ || _loc1_)
                        {
                           if(_watcherSetupUtil == null)
                           {
                              if(_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    addr164:
                                    §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_ImprovementReplacementMiniLayerWatcherSetupUtil");
                                    if(_loc4_)
                                    {
                                    }
                                    addr241:
                                    this.height = 313;
                                    if(!(_loc3_ && _loc1_))
                                    {
                                       addr251:
                                       this.showAttentionSign = true;
                                       if(_loc4_ || _loc3_)
                                       {
                                       }
                                    }
                                    addr273:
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
                                                   if(_loc3_)
                                                   {
                                                      break;
                                                   }
                                                   §§push(§§newactivation());
                                                   if(!(_loc4_ || _loc3_))
                                                   {
                                                      continue loop1;
                                                   }
                                                   §§push(§§pop().§§slot[4]);
                                                   if(!_loc3_)
                                                   {
                                                      §§push(uint(§§pop() + 1));
                                                      if(_loc3_ && _loc3_)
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
                                                   if(!_loc3_)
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
                              }
                              §§push(§§newactivation());
                              if(_loc4_ || _loc3_)
                              {
                              }
                              addr270:
                              §§pop().§§slot[4] = 0;
                              §§goto(addr273);
                           }
                           addr191:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return ImprovementReplacementMiniLayer[param1];
                           },bindings,watchers);
                           if(_loc4_)
                           {
                              addr202:
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(!_loc3_)
                              {
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(_loc3_)
                                 {
                                 }
                              }
                              §§goto(addr241);
                           }
                        }
                        addr269:
                        §§goto(addr270);
                        §§push(§§newactivation());
                     }
                     §§pop().§§slot[5]["init"](null);
                     if(_loc4_)
                     {
                        §§goto(addr191);
                     }
                     §§goto(addr251);
                  }
                  this.width = 540;
                  if(!_loc3_)
                  {
                     §§goto(addr241);
                  }
                  §§goto(addr251);
               }
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ImprovementReplacementMiniLayer_Array1_c);
               if(_loc4_)
               {
                  §§goto(addr269);
               }
               §§goto(addr241);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && Boolean(this)))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_ || _loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc3_)
                        {
                           super();
                           if(!(_loc3_ && _loc3_))
                           {
                              mx_internal::_document = this;
                              if(_loc4_ || _loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr164);
                              }
                              §§goto(addr191);
                           }
                           addr113:
                           §§push(§§newactivation());
                           if(!(_loc3_ && _loc2_))
                           {
                              §§goto(addr121);
                           }
                           §§goto(addr179);
                        }
                     }
                     §§goto(addr202);
                  }
               }
               §§goto(addr164);
            }
            §§goto(addr251);
         }
         §§pop().§§slot[1] = this._ImprovementReplacementMiniLayer_bindingsSetup();
         if(_loc4_ || _loc3_)
         {
            §§goto(addr113);
         }
         §§goto(addr251);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            ImprovementReplacementMiniLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr31);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc3_)
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr31:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(this._data);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && _loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                           §§pop();
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(this._isDirty);
                              if(_loc1_)
                              {
                              }
                           }
                           addr155:
                           this.newImprovementBadge.briskDynaVo = this._data.newImproBadge;
                           if(_loc1_ || _loc2_)
                           {
                              §§push(this._data);
                              if(_loc1_ || _loc1_)
                              {
                              }
                              addr362:
                              addr365:
                              addr363:
                              if(§§pop().state == ImprovementReplacementMiniLayerVo.STATE_REPLACE_EXPIRED)
                              {
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    title = LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.expired.title.capital");
                                    if(_loc1_ || _loc2_)
                                    {
                                       addr392:
                                       this.flavourText.text = LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.expired.flavour");
                                       addr388:
                                       if(_loc1_)
                                       {
                                          addr397:
                                          this.oldImprovement.alpha = 0.7;
                                          if(_loc1_)
                                          {
                                             addr401:
                                             TweenMax.to(this.oldImprovement,0,{"colorMatrixFilter":{
                                                "amount":1,
                                                "saturation":0
                                             }});
                                             if(_loc2_ && Boolean(this))
                                             {
                                             }
                                          }
                                          addr463:
                                          §§push(this.leftButton);
                                          if(_loc1_ || Boolean(this))
                                          {
                                             addr473:
                                             §§pop().libNameLeft = "gui_resources_icons";
                                             addr472:
                                             if(_loc1_ || _loc1_)
                                             {
                                                addr481:
                                                §§push(this.leftButton);
                                                if(_loc1_)
                                                {
                                                   §§push(true);
                                                   if(_loc1_ || _loc2_)
                                                   {
                                                      §§pop().useConfirmation = §§pop();
                                                      if(_loc1_)
                                                      {
                                                      }
                                                   }
                                                   addr539:
                                                   §§pop().showPlus = §§pop();
                                                   if(_loc1_ || Boolean(this))
                                                   {
                                                   }
                                                   addr568:
                                                   §§push(this.leftButton);
                                                   if(_loc1_ || _loc1_)
                                                   {
                                                   }
                                                }
                                                addr598:
                                                §§pop().addEventListener(MouseEvent.ROLL_OVER,this.onLeftButtonRollOver);
                                             }
                                             §§push(this.leftButton);
                                             if(_loc1_ || _loc1_)
                                             {
                                                §§push(this._data);
                                                if(!(_loc2_ && _loc2_))
                                                {
                                                   §§pop().priceToConfirm = §§pop().improvementVo.renewalPrice;
                                                   addr557:
                                                   if(!(_loc2_ && _loc1_))
                                                   {
                                                      addr524:
                                                      §§push(this.leftButton);
                                                      if(!_loc2_)
                                                      {
                                                         §§push(this._data);
                                                         if(_loc2_ && Boolean(this))
                                                         {
                                                         }
                                                         addr553:
                                                         §§pop().showSparkle = §§pop().renewalAffordable;
                                                         if(_loc2_)
                                                         {
                                                         }
                                                         §§goto(addr568);
                                                      }
                                                      §§goto(addr553);
                                                      §§push(this._data);
                                                   }
                                                   if(this._data.renewalAffordable)
                                                   {
                                                      if(_loc1_ || _loc2_)
                                                      {
                                                         §§goto(addr568);
                                                      }
                                                   }
                                                }
                                                §§goto(addr539);
                                                §§push(!§§pop().renewalAffordable);
                                             }
                                             §§goto(addr598);
                                          }
                                          §§pop().toolTip = LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.expired.btn.renew.tooltip");
                                          if(_loc1_ || _loc1_)
                                          {
                                          }
                                       }
                                    }
                                    addr420:
                                    §§push(this.leftButton);
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       addr429:
                                       §§push(LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.expired.btn.renew.capital"));
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          §§pop().label = §§pop();
                                          if(_loc1_)
                                          {
                                             addr443:
                                             §§push(this.leftButton);
                                             if(_loc1_ || _loc2_)
                                             {
                                                §§push("dd_button_icon");
                                                if(_loc1_)
                                                {
                                                   addr455:
                                                   §§pop().imageNameLeft = §§pop();
                                                   if(_loc1_ || _loc1_)
                                                   {
                                                      §§goto(addr463);
                                                   }
                                                   §§goto(addr524);
                                                }
                                                §§goto(addr473);
                                             }
                                             §§goto(addr598);
                                          }
                                       }
                                       §§goto(addr463);
                                    }
                                    §§goto(addr472);
                                 }
                                 addr547:
                                 §§push(this.leftButton);
                                 if(!_loc2_)
                                 {
                                    §§goto(addr524);
                                 }
                                 §§goto(addr463);
                              }
                              §§goto(addr603);
                           }
                        }
                        §§push(§§pop());
                     }
                  }
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        this._isDirty = false;
                        if(_loc1_)
                        {
                           §§push(this.replaceButton);
                           if(_loc1_ || _loc2_)
                           {
                              §§push(LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.btn.replace.capital"));
                              if(_loc1_)
                              {
                                 §§pop().label = §§pop();
                                 if(_loc1_ || _loc1_)
                                 {
                                 }
                                 addr290:
                                 §§push(this.leftButton);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§push("icon_cancel");
                                    if(_loc1_ || _loc1_)
                                    {
                                       addr314:
                                       §§pop().imageNameLeft = §§pop();
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          §§push(this.leftButton);
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr429);
                                       }
                                       §§goto(addr420);
                                    }
                                    §§goto(addr473);
                                 }
                                 addr326:
                                 §§push("gui_popups_miniLayer");
                                 if(_loc1_ || _loc1_)
                                 {
                                    §§pop().libNameLeft = §§pop();
                                    if(!_loc2_)
                                    {
                                       addr337:
                                       §§push(this.leftButton);
                                       if(_loc1_)
                                       {
                                          §§push(false);
                                          if(_loc1_)
                                          {
                                             addr344:
                                             §§pop().useConfirmation = §§pop();
                                             if(_loc2_ && _loc2_)
                                             {
                                                §§goto(addr420);
                                             }
                                             else
                                             {
                                                addr352:
                                             }
                                          }
                                          §§goto(addr539);
                                       }
                                       §§goto(addr463);
                                    }
                                 }
                                 §§goto(addr455);
                              }
                              addr95:
                              §§pop().toolTip = §§pop();
                              if(_loc1_)
                              {
                                 §§push(this.oldImprovement);
                                 if(_loc1_ || _loc2_)
                                 {
                                    §§pop().briskDynaVo = this._data.oldImproData;
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       this.oldImprovementBackground.briskDynaVo = this._data.oldImproBackground;
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          this.oldImprovementBadge.briskDynaVo = this._data.oldImproBadge;
                                          if(!_loc2_)
                                          {
                                             this.newImprovement.briskDynaVo = this._data.newImproData;
                                             if(!_loc2_)
                                             {
                                                this.newImprovementBackground.briskDynaVo = this._data.newImproBackground;
                                                if(_loc1_)
                                                {
                                                }
                                                §§goto(addr463);
                                             }
                                             §§goto(addr443);
                                          }
                                          addr197:
                                          title = LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.title.capital");
                                          if(!_loc2_)
                                          {
                                             §§push(this.flavourText);
                                             if(!(_loc2_ && Boolean(this)))
                                             {
                                                §§push(LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.flavour"));
                                                if(_loc1_)
                                                {
                                                   §§pop().text = §§pop();
                                                   if(_loc1_ || Boolean(this))
                                                   {
                                                      §§push(this.leftButton);
                                                      if(!_loc2_)
                                                      {
                                                         §§push(LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.btn.keep.capital"));
                                                         if(_loc1_)
                                                         {
                                                            §§pop().label = §§pop();
                                                            if(_loc1_)
                                                            {
                                                            }
                                                            §§goto(addr420);
                                                         }
                                                         §§goto(addr463);
                                                      }
                                                      addr263:
                                                      §§push(false);
                                                      if(!_loc2_)
                                                      {
                                                         §§pop().showSparkle = §§pop();
                                                         if(_loc1_ || _loc1_)
                                                         {
                                                            §§push(this.leftButton);
                                                            if(_loc1_)
                                                            {
                                                               §§push("styleName");
                                                               if(!_loc2_)
                                                               {
                                                                  §§pop().setStyle(§§pop(),"abort");
                                                                  if(_loc1_ || _loc1_)
                                                                  {
                                                                  }
                                                                  §§goto(addr337);
                                                               }
                                                               §§goto(addr314);
                                                            }
                                                         }
                                                         §§goto(addr463);
                                                      }
                                                      §§goto(addr344);
                                                   }
                                                   §§goto(addr481);
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr388);
                                             }
                                             §§goto(addr392);
                                          }
                                          §§push(this.leftButton);
                                          if(!_loc2_)
                                          {
                                             §§push(LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.btn.keep.tooltip"));
                                             if(_loc1_ || Boolean(this))
                                             {
                                                §§pop().toolTip = §§pop();
                                                if(_loc1_)
                                                {
                                                   §§push(this.leftButton);
                                                   if(!_loc2_)
                                                   {
                                                      §§goto(addr263);
                                                   }
                                                   §§goto(addr463);
                                                }
                                                §§goto(addr557);
                                             }
                                             §§goto(addr463);
                                          }
                                          §§goto(addr326);
                                       }
                                       §§goto(addr290);
                                    }
                                    §§goto(addr155);
                                 }
                                 §§goto(addr397);
                              }
                           }
                           addr91:
                           §§goto(addr95);
                           §§push(LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.btn.replace.tooltip"));
                        }
                        §§goto(addr547);
                     }
                     §§goto(addr401);
                  }
                  addr603:
                  return;
               }
               §§push(§§pop().state);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(ImprovementReplacementMiniLayerVo.STATE_REPLACE);
                  if(_loc1_ || _loc1_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc1_)
                        {
                           §§goto(addr197);
                        }
                        §§goto(addr352);
                     }
                     else
                     {
                        §§push(this._data);
                        if(_loc1_ || _loc2_)
                        {
                           §§goto(addr362);
                        }
                     }
                     §§goto(addr557);
                  }
                  §§goto(addr365);
               }
               §§goto(addr363);
            }
            §§goto(addr481);
            §§push(this.leftButton);
         }
         §§goto(addr91);
         §§push(this.replaceButton);
      }
      
      private function onLeftButtonRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(this.leftButton);
            if(_loc2_ || Boolean(this))
            {
               §§pop().removeEventListener(MouseEvent.ROLL_OVER,this.onLeftButtonRollOver);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(this.leftButton);
                  if(_loc2_ || Boolean(param1))
                  {
                     §§pop().addEventListener(MouseEvent.ROLL_OUT,this.onLeftButtonRollOut);
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr82);
            }
            §§goto(addr73);
         }
         addr73:
         §§pop().label = LocaUtils.getThousendSeperatedNumber(Math.abs(this._data.improvementVo.renewalPrice));
         addr82:
         this.leftButton;
      }
      
      private function onLeftButtonRollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.leftButton);
            if(!_loc3_)
            {
               §§pop().removeEventListener(MouseEvent.ROLL_OUT,this.onLeftButtonRollOut);
               if(_loc2_)
               {
                  §§push(this.leftButton);
                  if(_loc3_)
                  {
                  }
                  addr46:
                  §§pop().label = LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.replace.expired.btn.renew.capital");
               }
               addr44:
               §§goto(addr46);
               §§push(this.leftButton);
            }
            §§pop().addEventListener(MouseEvent.ROLL_OVER,this.onLeftButtonRollOver);
            if(!_loc3_)
            {
               §§goto(addr44);
            }
         }
      }
      
      public function set data(param1:ImprovementReplacementMiniLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._data = param1;
            if(!(_loc2_ && Boolean(param1)))
            {
               this._isDirty = true;
               if(_loc2_)
               {
               }
            }
            §§goto(addr40);
         }
         invalidateProperties();
         addr40:
      }
      
      private function handleReplace() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            dispatchEvent(new Event(REPLACE_IMPROVEMENT,true,true));
         }
      }
      
      private function handleLeftButtonAction() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._data);
            if(!_loc1_)
            {
               §§push(§§pop().state);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(ImprovementReplacementMiniLayerVo.STATE_REPLACE);
                  if(_loc2_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc2_)
                        {
                           dispatchEvent(new Event(KEEP_IMPROVEMENT,true,true));
                           if(_loc1_)
                           {
                           }
                        }
                        addr92:
                     }
                     else
                     {
                        §§push(this._data);
                     }
                     §§goto(addr100);
                  }
                  §§goto(addr57);
               }
               addr55:
               addr57:
               if(§§pop() == §§pop())
               {
                  if(_loc2_ || _loc1_)
                  {
                     if(this.leftButton.showPlus)
                     {
                        if(!_loc1_)
                        {
                           dispatchEvent(new Event(OPEN_TREASURY,true,true));
                           if(_loc1_ && Boolean(this))
                           {
                           }
                        }
                     }
                     else
                     {
                        dispatchEvent(new Event(RENEW_IMPROVEMENT,true,true));
                     }
                  }
                  §§goto(addr92);
               }
               addr100:
               return;
               §§push(ImprovementReplacementMiniLayerVo.STATE_REPLACE_EXPIRED);
            }
            §§goto(addr55);
            §§push(§§pop().state);
         }
         §§goto(addr100);
      }
      
      private function handleImprovementOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(param1.currentTarget is Group)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  if(param1.currentTarget as Group == this.oldImprovementGroup)
                  {
                     if(_loc2_)
                     {
                     }
                     addr64:
                  }
                  else if(param1.currentTarget as Group == this.newImprovementGroup)
                  {
                     if(_loc2_)
                     {
                        dispatchEvent(new Event(NEW_IMPRO_OVER,true,true));
                     }
                  }
               }
            }
            §§goto(addr81);
         }
         dispatchEvent(new Event(OLD_IMPRO_OVER,true,true));
         if(_loc2_ || Boolean(param1))
         {
            §§goto(addr64);
         }
         addr81:
      }
      
      private function handleImprovementOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            dispatchEvent(new Event(IMPRO_OUT,true,true));
         }
      }
      
      private function _ImprovementReplacementMiniLayer_Array1_c() : Array
      {
         return [this._ImprovementReplacementMiniLayer_VGroup1_c(),this._ImprovementReplacementMiniLayer_UiInfolayerAlignmentLine1_i()];
      }
      
      private function _ImprovementReplacementMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr84:
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr97);
            }
            addr94:
            _loc1_.document = this;
            §§goto(addr97);
         }
         _loc1_.verticalAlign = "top";
         if(!_loc3_)
         {
            _loc1_.gap = 10;
            if(_loc2_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._ImprovementReplacementMiniLayer_HGroup1_c(),this._ImprovementReplacementMiniLayer_HGroup2_c(),this._ImprovementReplacementMiniLayer_HGroup5_c()];
               if(_loc3_)
               {
               }
               addr97:
               return _loc1_;
            }
            §§goto(addr84);
         }
         §§goto(addr94);
      }
      
      private function _ImprovementReplacementMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 90;
            if(_loc2_ || _loc2_)
            {
               _loc1_.height = 50;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                     addr90:
                     _loc1_.document = this;
                  }
               }
               _loc1_.mxmlContent = [this._ImprovementReplacementMiniLayer_LocaLabel1_i()];
               if(!(_loc3_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr90);
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementReplacementMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(!_loc3_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "flavourText";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr94);
                  }
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr94);
                     }
                  }
               }
            }
            this.flavourText = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr94);
         }
         BindingManager.executeBindings(this,"flavourText",this.flavourText);
         addr94:
         return _loc1_;
      }
      
      private function _ImprovementReplacementMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.gap = 20;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._ImprovementReplacementMiniLayer_Group1_i(),this._ImprovementReplacementMiniLayer_BriskImageDynaLib5_c(),this._ImprovementReplacementMiniLayer_Group2_i()];
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ImprovementReplacementMiniLayer_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._ImprovementReplacementMiniLayer_BriskImageDynaLib1_i(),this._ImprovementReplacementMiniLayer_HGroup3_c(),this._ImprovementReplacementMiniLayer_BriskImageDynaLib3_i(),this._ImprovementReplacementMiniLayer_BriskImageDynaLib4_c()];
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.addEventListener("mouseOver",this.__oldImprovementGroup_mouseOver);
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.addEventListener("mouseOut",this.__oldImprovementGroup_mouseOut);
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr112);
               }
               addr101:
               this.oldImprovementGroup = _loc1_;
               if(_loc3_)
               {
                  addr106:
                  BindingManager.executeBindings(this,"oldImprovementGroup",this.oldImprovementGroup);
               }
               §§goto(addr112);
            }
            _loc1_.id = "oldImprovementGroup";
            if(_loc2_)
            {
            }
            §§goto(addr106);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            addr112:
            return _loc1_;
         }
         §§goto(addr101);
      }
      
      private function _ImprovementReplacementMiniLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "hip_cardboard_small";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "oldImprovementBackground";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr83);
               }
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr68:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr73:
                  this.oldImprovementBackground = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr83);
                  }
               }
               §§goto(addr83);
            }
            addr83:
            BindingManager.executeBindings(this,"oldImprovementBackground",this.oldImprovementBackground);
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ImprovementReplacementMiniLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.height = 118;
            if(_loc2_)
            {
               _loc1_.width = 118;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr73:
                  _loc1_.mxmlContent = [this._ImprovementReplacementMiniLayer_BriskImageDynaLib2_i()];
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr85:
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
            return _loc1_;
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr73);
         }
         §§goto(addr85);
      }
      
      private function _ImprovementReplacementMiniLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.id = "oldImprovement";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr70);
               }
               §§goto(addr54);
            }
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr54:
            this.oldImprovement = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               BindingManager.executeBindings(this,"oldImprovement",this.oldImprovement);
            }
            §§goto(addr70);
         }
         addr70:
         return _loc1_;
      }
      
      private function _ImprovementReplacementMiniLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.left = 3;
               if(_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "hip_badge_common_small";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.id = "oldImprovementBadge";
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr104);
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr104);
            }
            this.oldImprovementBadge = _loc1_;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"oldImprovementBadge",this.oldImprovementBadge);
         addr104:
         return _loc1_;
      }
      
      private function _ImprovementReplacementMiniLayer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "delete_indicator";
               if(_loc2_)
               {
                  _loc1_.right = -6;
                  if(_loc2_)
                  {
                     _loc1_.top = -6;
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
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      public function __oldImprovementGroup_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleImprovementOver(param1);
         }
      }
      
      public function __oldImprovementGroup_mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.handleImprovementOut(param1);
         }
      }
      
      private function _ImprovementReplacementMiniLayer_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr49);
         }
         _loc1_.dynaBmpSourceName = "replace_icon";
         if(_loc3_)
         {
            addr49:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  addr59:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _ImprovementReplacementMiniLayer_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._ImprovementReplacementMiniLayer_BriskImageDynaLib6_i(),this._ImprovementReplacementMiniLayer_HGroup4_c(),this._ImprovementReplacementMiniLayer_BriskImageDynaLib8_i()];
            if(_loc3_ || _loc3_)
            {
               _loc1_.addEventListener("mouseOver",this.__newImprovementGroup_mouseOver);
               if(_loc3_)
               {
                  _loc1_.addEventListener("mouseOut",this.__newImprovementGroup_mouseOut);
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.id = "newImprovementGroup";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  addr94:
                  this.newImprovementGroup = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"newImprovementGroup",this.newImprovementGroup);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr94);
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementReplacementMiniLayer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "hip_cardboard_small";
               if(!_loc2_)
               {
                  _loc1_.id = "newImprovementBackground";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr74:
                  this.newImprovementBackground = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     addr84:
                     BindingManager.executeBindings(this,"newImprovementBackground",this.newImprovementBackground);
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr74);
               }
               §§goto(addr84);
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementReplacementMiniLayer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.height = 118;
            if(_loc3_)
            {
            }
            addr65:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr70:
                  _loc1_.document = this;
               }
            }
            §§goto(addr73);
         }
         _loc1_.width = 118;
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ && _loc2_)
            {
            }
            addr73:
            return _loc1_;
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._ImprovementReplacementMiniLayer_BriskImageDynaLib7_i()];
            if(_loc2_)
            {
               §§goto(addr65);
            }
         }
         §§goto(addr70);
      }
      
      private function _ImprovementReplacementMiniLayer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.id = "newImprovement";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr74:
                  BindingManager.executeBindings(this,"newImprovement",this.newImprovement);
               }
               addr64:
               this.newImprovement = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr80);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr64);
         }
         addr80:
         return _loc1_;
      }
      
      private function _ImprovementReplacementMiniLayer_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.left = 3;
               if(!_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "hip_badge_common_small";
                  if(_loc3_)
                  {
                     _loc1_.id = "newImprovementBadge";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr79:
                  BindingManager.executeBindings(this,"newImprovementBadge",this.newImprovementBadge);
               }
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            this.newImprovementBadge = _loc1_;
            if(_loc3_)
            {
               §§goto(addr79);
            }
         }
         return _loc1_;
      }
      
      public function __newImprovementGroup_mouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.handleImprovementOver(param1);
         }
      }
      
      public function __newImprovementGroup_mouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.handleImprovementOut(param1);
         }
      }
      
      private function _ImprovementReplacementMiniLayer_HGroup5_c() : HGroup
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
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.gap = 10;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.mxmlContent = [this._ImprovementReplacementMiniLayer_MultistateButton1_i(),this._ImprovementReplacementMiniLayer_MultistateButton2_i()];
                     if(_loc2_)
                     {
                     }
                     §§goto(addr86);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr86);
            }
         }
         _loc1_.document = this;
         addr86:
         return _loc1_;
      }
      
      private function _ImprovementReplacementMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 204;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.addEventListener("click",this.__leftButton_click);
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "leftButton";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           _loc1_.document = this;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                     }
                     this.leftButton = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            BindingManager.executeBindings(this,"leftButton",this.leftButton);
         }
         return _loc1_;
      }
      
      public function __leftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.handleLeftButtonAction();
         }
      }
      
      private function _ImprovementReplacementMiniLayer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 204;
            if(!_loc2_)
            {
               _loc1_.imageNameLeft = "icon_check";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.libNameLeft = "gui_popups_miniLayer";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.styleName = "confirm";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.addEventListener("click",this.__replaceButton_click);
                        if(_loc2_)
                        {
                        }
                        addr96:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                           addr101:
                           this.replaceButton = _loc1_;
                           if(_loc2_ && _loc3_)
                           {
                           }
                        }
                     }
                  }
                  addr84:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        §§goto(addr96);
                     }
                  }
                  §§goto(addr101);
               }
               BindingManager.executeBindings(this,"replaceButton",this.replaceButton);
            }
            §§goto(addr117);
         }
         _loc1_.id = "replaceButton";
         if(_loc3_ || _loc3_)
         {
            §§goto(addr84);
         }
         addr117:
         return _loc1_;
      }
      
      public function __replaceButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.handleReplace();
         }
      }
      
      private function _ImprovementReplacementMiniLayer_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_ || _loc2_)
         {
            _loc1_.left = 74;
            if(!_loc2_)
            {
               _loc1_.top = 65;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.right = 80;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr89);
               }
               addr84:
               this.uiInfolayerAlignmentLine = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr89);
            }
            _loc1_.id = "uiInfolayerAlignmentLine";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr89);
               }
               §§goto(addr84);
            }
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr84);
         }
         addr89:
         BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         return _loc1_;
      }
      
      private function _ImprovementReplacementMiniLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr75);
            }
            §§push(§§newactivation());
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr75);
            }
         }
         addr75:
         §§push(§§newactivation());
         if(_loc2_ || _loc1_)
         {
            §§push(§§pop().§§slot[1]);
            if(!_loc3_)
            {
               addr84:
               §§push(0);
               if(!_loc3_)
               {
                  §§pop()[§§pop()] = new Binding(this,function():uint
                  {
                     return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                  },null,"uiInfolayerAlignmentLine.alignment");
                  if(_loc2_)
                  {
                  }
                  addr91:
                  §§push(§§newactivation());
               }
               §§pop()[§§pop()] = new Binding(this,function():uint
               {
                  return ImprovementReplacementMiniLayerMediator.LINE_ID_0;
               },null,"uiInfolayerAlignmentLine.lineId");
               §§goto(addr91);
            }
            addr83:
            §§goto(addr84);
            §§push(1);
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr83);
         }
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get leftButton() : MultistateButton
      {
         return this._1632457241leftButton;
      }
      
      public function set leftButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1632457241leftButton;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     addr64:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"leftButton",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1632457241leftButton = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr53);
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get newImprovement() : BriskImageDynaLib
      {
         return this._305571606newImprovement;
      }
      
      public function set newImprovement(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._305571606newImprovement;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._305571606newImprovement = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newImprovement",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get newImprovementBackground() : BriskImageDynaLib
      {
         return this._1784902884newImprovementBackground;
      }
      
      public function set newImprovementBackground(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1784902884newImprovementBackground;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1784902884newImprovementBackground = param1;
                  if(_loc4_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newImprovementBackground",_loc2_,param1));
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
      public function get newImprovementBadge() : BriskImageDynaLib
      {
         return this._36962861newImprovementBadge;
      }
      
      public function set newImprovementBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._36962861newImprovementBadge;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._36962861newImprovementBadge = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newImprovementBadge",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§goto(addr54);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get newImprovementGroup() : Group
      {
         return this._42097929newImprovementGroup;
      }
      
      public function set newImprovementGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._42097929newImprovementGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._42097929newImprovementGroup = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newImprovementGroup",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get oldImprovement() : BriskImageDynaLib
      {
         return this._411412433oldImprovement;
      }
      
      public function set oldImprovement(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._411412433oldImprovement;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._411412433oldImprovement = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"oldImprovement",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get oldImprovementBackground() : BriskImageDynaLib
      {
         return this._1909676733oldImprovementBackground;
      }
      
      public function set oldImprovementBackground(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1909676733oldImprovementBackground;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr68);
         }
         this._1909676733oldImprovementBackground = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"oldImprovementBackground",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get oldImprovementBadge() : BriskImageDynaLib
      {
         return this._859838644oldImprovementBadge;
      }
      
      public function set oldImprovementBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._859838644oldImprovementBadge;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._859838644oldImprovementBadge = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"oldImprovementBadge",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get oldImprovementGroup() : Group
      {
         return this._864973712oldImprovementGroup;
      }
      
      public function set oldImprovementGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._864973712oldImprovementGroup;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._864973712oldImprovementGroup = param1;
                  if(_loc3_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"oldImprovementGroup",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get replaceButton() : MultistateButton
      {
         return this._580382470replaceButton;
      }
      
      public function set replaceButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._580382470replaceButton;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._580382470replaceButton = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
                  addr70:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"replaceButton",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                     §§goto(addr70);
                  }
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
         }
         addr68:
      }
   }
}

