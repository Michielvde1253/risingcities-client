package net.bigpoint.cityrama.view.miniLayer.ui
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
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class FlashUpgradePromotionMiniLayer extends MiniLayerWindow implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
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
      
      public var _FlashUpgradePromotionMiniLayer_BriskImageDynaLib1:BriskImageDynaLib;
      
      public var _FlashUpgradePromotionMiniLayer_BriskImageDynaLib3:BriskImageDynaLib;
      
      public var _FlashUpgradePromotionMiniLayer_BriskImageDynaLib4:BriskImageDynaLib;
      
      private var _1480909402acceptButton:MultistateButton;
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _1642411238linkLabel:LocaLabel;
      
      private var _2112922897polaroidImage:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function FlashUpgradePromotionMiniLayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc2_)
         {
            §§push(null);
            if(!(_loc3_ && _loc3_))
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                  }
                  addr102:
                  §§pop().§§slot[1] = this._FlashUpgradePromotionMiniLayer_bindingsSetup();
                  if(!_loc3_)
                  {
                     addr108:
                     §§push(§§newactivation());
                     if(_loc4_ || _loc2_)
                     {
                        §§pop().§§slot[2] = [];
                        if(_loc4_ || _loc2_)
                        {
                           addr154:
                           §§push(§§newactivation());
                           if(_loc4_ || _loc2_)
                           {
                              §§pop().§§slot[3] = this;
                              if(_loc4_)
                              {
                                 if(_watcherSetupUtil == null)
                                 {
                                    if(_loc4_)
                                    {
                                    }
                                    addr192:
                                    mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                       if(!_loc3_)
                                       {
                                          this.mxmlContentFactory = new DeferredInstanceFromFunction(this._FlashUpgradePromotionMiniLayer_Array1_c);
                                          if(_loc4_)
                                          {
                                          }
                                          addr255:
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
                                                         if(_loc3_)
                                                         {
                                                            continue loop0;
                                                         }
                                                         §§push(§§newactivation());
                                                         if(_loc3_)
                                                         {
                                                            continue loop1;
                                                         }
                                                         §§push(§§pop().§§slot[4]);
                                                         if(_loc3_)
                                                         {
                                                            break;
                                                         }
                                                         §§push(uint(§§pop() + 1));
                                                         if(_loc3_)
                                                         {
                                                            break;
                                                         }
                                                         §§push(§§newactivation());
                                                         if(!_loc4_)
                                                         {
                                                            continue;
                                                         }
                                                         §§pop().§§slot[4] = §§pop();
                                                         if(_loc4_ || _loc3_)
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
                                       addr239:
                                       this.addEventListener("creationComplete",this.___FlashUpgradePromotionMiniLayer_MiniLayerWindow1_creationComplete);
                                       if(_loc4_ || _loc3_)
                                       {
                                       }
                                       §§goto(addr255);
                                    }
                                    §§push(§§newactivation());
                                 }
                              }
                           }
                           §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_FlashUpgradePromotionMiniLayerWatcherSetupUtil");
                           if(_loc3_)
                           {
                           }
                           §§goto(addr255);
                        }
                        addr176:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return FlashUpgradePromotionMiniLayer[param1];
                        },bindings,watchers);
                        if(_loc4_ || _loc3_)
                        {
                           §§goto(addr192);
                        }
                        §§goto(addr255);
                     }
                     addr252:
                     §§pop().§§slot[4] = 0;
                     §§goto(addr255);
                  }
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§pop().§§slot[5]["init"](null);
                     if(!_loc3_)
                     {
                        §§goto(addr176);
                     }
                     §§goto(addr255);
                  }
                  §§goto(addr252);
               }
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§goto(addr154);
               }
               §§goto(addr252);
            }
            addr42:
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc2_))
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc2_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc3_ && _loc3_))
                        {
                           super();
                           if(_loc3_)
                           {
                           }
                           §§goto(addr255);
                        }
                        mx_internal::_document = this;
                        if(_loc4_)
                        {
                        }
                        §§goto(addr239);
                     }
                     §§goto(addr108);
                  }
                  §§push(§§newactivation());
                  if(_loc4_ || Boolean(this))
                  {
                     §§goto(addr102);
                  }
               }
               §§goto(addr154);
            }
            §§goto(addr192);
         }
         §§goto(addr42);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            FlashUpgradePromotionMiniLayer._watcherSetupUtil = param1;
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
                  if(!(_loc3_ && _loc3_))
                  {
                     return;
                  }
               }
            }
            §§goto(addr48);
         }
         this.__moduleFactoryInitialized = true;
         addr48:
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
         if(_loc3_)
         {
            this.title = LocaUtils.getString("rcl.miniLayer.flashupgradepromotion","rcl.miniLayer.flashupgradepromotion.title.capital");
            if(_loc3_)
            {
               this.flavourLabel.text = LocaUtils.getString("rcl.miniLayer.flashupgradepromotion","rcl.miniLayer.flashupgradepromotion.flavour");
               if(_loc2_)
               {
               }
            }
            §§goto(addr53);
         }
         this.acceptButton.label = LocaUtils.getString("rcl.miniLayer.flashupgradepromotion","rcl.miniLayer.flashupgradepromotion.closebutton");
         if(!_loc2_)
         {
            this.linkLabel.text = "http://get.adobe.com/flashplayer/";
         }
         addr53:
      }
      
      private function linkLabel_rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.linkLabel.styleName = "miniLayerLinkTextOver";
         }
      }
      
      private function linkLabel_rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.linkLabel.styleName = "miniLayerLinkText";
         }
      }
      
      private function _FlashUpgradePromotionMiniLayer_Array1_c() : Array
      {
         return [this._FlashUpgradePromotionMiniLayer_HGroup1_c()];
      }
      
      private function _FlashUpgradePromotionMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.gap = 20;
            if(!_loc3_)
            {
               _loc1_.paddingLeft = 10;
               if(_loc2_ || Boolean(this))
               {
               }
               addr77:
               _loc1_.document = this;
            }
            §§goto(addr80);
         }
         _loc1_.mxmlContent = [this._FlashUpgradePromotionMiniLayer_Group1_c(),this._FlashUpgradePromotionMiniLayer_Group2_c()];
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr77);
               }
            }
         }
         addr80:
         return _loc1_;
      }
      
      private function _FlashUpgradePromotionMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.top = 30;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._FlashUpgradePromotionMiniLayer_BriskImageDynaLib1_i(),this._FlashUpgradePromotionMiniLayer_BriskImageDynaLib2_i()];
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr77:
                  _loc1_.document = this;
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr77);
               }
            }
         }
         return _loc1_;
      }
      
      private function _FlashUpgradePromotionMiniLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
               }
               §§goto(addr51);
            }
            _loc1_.id = "_FlashUpgradePromotionMiniLayer_BriskImageDynaLib1";
            if(_loc2_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc3_)
         {
            addr51:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr83);
            }
            this._FlashUpgradePromotionMiniLayer_BriskImageDynaLib1 = _loc1_;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr83);
         }
         addr83:
         BindingManager.executeBindings(this,"_FlashUpgradePromotionMiniLayer_BriskImageDynaLib1",this._FlashUpgradePromotionMiniLayer_BriskImageDynaLib1);
         return _loc1_;
      }
      
      private function _FlashUpgradePromotionMiniLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = -1;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalCenter = -1;
               if(_loc3_)
               {
                  _loc1_.id = "polaroidImage";
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr84:
                     BindingManager.executeBindings(this,"polaroidImage",this.polaroidImage);
                  }
               }
            }
            §§goto(addr90);
         }
         this.polaroidImage = _loc1_;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr84);
         }
         addr90:
         return _loc1_;
      }
      
      private function _FlashUpgradePromotionMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 258;
            if(_loc3_)
            {
               _loc1_.height = 213;
               if(_loc2_)
               {
               }
            }
            _loc1_.top = 10;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._FlashUpgradePromotionMiniLayer_BriskImageDynaLib3_i(),this._FlashUpgradePromotionMiniLayer_BriskImageDynaLib4_i(),this._FlashUpgradePromotionMiniLayer_VGroup1_c()];
               if(_loc2_)
               {
               }
               §§goto(addr65);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr65);
            }
         }
         addr65:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FlashUpgradePromotionMiniLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.id = "_FlashUpgradePromotionMiniLayer_BriskImageDynaLib3";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               this._FlashUpgradePromotionMiniLayer_BriskImageDynaLib3 = _loc1_;
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr69);
         }
         BindingManager.executeBindings(this,"_FlashUpgradePromotionMiniLayer_BriskImageDynaLib3",this._FlashUpgradePromotionMiniLayer_BriskImageDynaLib3);
         addr69:
         return _loc1_;
      }
      
      private function _FlashUpgradePromotionMiniLayer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.left = -10;
            if(_loc2_ || _loc3_)
            {
               _loc1_.top = -10;
               if(_loc2_)
               {
                  _loc1_.id = "_FlashUpgradePromotionMiniLayer_BriskImageDynaLib4";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
               }
               this._FlashUpgradePromotionMiniLayer_BriskImageDynaLib4 = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"_FlashUpgradePromotionMiniLayer_BriskImageDynaLib4",this._FlashUpgradePromotionMiniLayer_BriskImageDynaLib4);
         addr89:
         return _loc1_;
      }
      
      private function _FlashUpgradePromotionMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.width = 258;
            if(_loc2_)
            {
               _loc1_.paddingTop = 55;
               if(_loc3_)
               {
               }
               §§goto(addr89);
            }
         }
         _loc1_.paddingLeft = 10;
         if(_loc2_ || _loc3_)
         {
            _loc1_.gap = 10;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.paddingRight = 10;
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.mxmlContent = [this._FlashUpgradePromotionMiniLayer_LocaLabel1_i(),this._FlashUpgradePromotionMiniLayer_LocaLabel2_i(),this._FlashUpgradePromotionMiniLayer_MultistateButton1_i()];
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
            }
         }
         addr89:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _FlashUpgradePromotionMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc3_ || _loc2_)
               {
               }
               addr74:
               BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
            }
            _loc1_.id = "flavourLabel";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.flavourLabel = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr74);
         }
         return _loc1_;
      }
      
      private function _FlashUpgradePromotionMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.styleName = "miniLayerLinkText";
               if(_loc3_)
               {
               }
            }
            §§goto(addr82);
         }
         _loc1_.addEventListener("rollOver",this.__linkLabel_rollOver);
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.addEventListener("rollOut",this.__linkLabel_rollOut);
            if(_loc2_)
            {
               _loc1_.id = "linkLabel";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr87);
               }
               §§goto(addr92);
            }
         }
         addr82:
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr87:
            this.linkLabel = _loc1_;
            if(!_loc3_)
            {
               addr92:
               BindingManager.executeBindings(this,"linkLabel",this.linkLabel);
            }
         }
         return _loc1_;
      }
      
      public function __linkLabel_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.linkLabel_rollOverHandler(param1);
         }
      }
      
      public function __linkLabel_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.linkLabel_rollOutHandler(param1);
         }
      }
      
      private function _FlashUpgradePromotionMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 210;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "acceptButton";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                     addr79:
                     BindingManager.executeBindings(this,"acceptButton",this.acceptButton);
                  }
                  addr74:
                  this.acceptButton = _loc1_;
                  if(_loc3_)
                  {
                     §§goto(addr79);
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr74);
               }
               §§goto(addr79);
            }
         }
         return _loc1_;
      }
      
      public function ___FlashUpgradePromotionMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      private function _FlashUpgradePromotionMiniLayer_bindingsSetup() : Array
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
               if(_loc3_ || _loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                        {
                           return new BriskDynaVo(BriskDynaVo.LIB_QUEST,"quest_polaroidframe");
                        },null,"_FlashUpgradePromotionMiniLayer_BriskImageDynaLib1.briskDynaVo");
                        if(!(_loc2_ && _loc1_))
                        {
                           §§push(§§newactivation());
                           if(_loc2_)
                           {
                           }
                        }
                        addr149:
                        §§push(§§newactivation());
                        if(_loc3_ || _loc2_)
                        {
                           addr157:
                           §§push(§§pop().§§slot[1]);
                           if(!_loc2_)
                           {
                              addr161:
                              §§pop()[3] = new Binding(this,function():BriskDynaVo
                              {
                                 return new BriskDynaVo(BriskDynaVo.LIB_FIELD_INFOLAYER,"infolayer_icon_attention");
                              },null,"_FlashUpgradePromotionMiniLayer_BriskImageDynaLib4.briskDynaVo");
                           }
                           §§goto(addr170);
                        }
                     }
                     addr128:
                     §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                     {
                        return new BriskDynaVo(BriskDynaVo.LIB_RESIDENTIAL_NEW,"quadrille_paper_small");
                     },null,"_FlashUpgradePromotionMiniLayer_BriskImageDynaLib3.briskDynaVo");
                     if(!(_loc2_ && _loc3_))
                     {
                        §§goto(addr149);
                     }
                  }
                  addr120:
                  §§push(2);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr128);
                  }
                  §§goto(addr161);
               }
               addr169:
               addr170:
               return §§pop();
               §§push(§§pop().§§slot[1]);
            }
            §§goto(addr169);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc3_))
         {
            §§push(1);
            if(!(_loc2_ && _loc1_))
            {
               §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
               {
                  return new BriskDynaVo(BriskDynaVo.LIB_QUEST,"quest_polaroid_reward");
               },null,"polaroidImage.briskDynaVo");
               if(!(_loc2_ && _loc2_))
               {
                  §§push(§§newactivation());
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(§§pop().§§slot[1]);
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr161);
                  }
                  §§goto(addr157);
               }
               §§goto(addr149);
            }
            §§goto(addr161);
         }
         §§goto(addr120);
      }
      
      [Bindable(event="propertyChange")]
      public function get acceptButton() : MultistateButton
      {
         return this._1480909402acceptButton;
      }
      
      public function set acceptButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1480909402acceptButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"acceptButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1480909402acceptButton = param1;
         if(_loc4_)
         {
            §§goto(addr54);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourLabel() : LocaLabel
      {
         return this._949820541flavourLabel;
      }
      
      public function set flavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._949820541flavourLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr43:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
            }
            §§goto(addr51);
         }
         this._949820541flavourLabel = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr51:
            return;
         }
         §§goto(addr43);
      }
      
      [Bindable(event="propertyChange")]
      public function get linkLabel() : LocaLabel
      {
         return this._1642411238linkLabel;
      }
      
      public function set linkLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1642411238linkLabel;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1642411238linkLabel = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"linkLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get polaroidImage() : BriskImageDynaLib
      {
         return this._2112922897polaroidImage;
      }
      
      public function set polaroidImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2112922897polaroidImage;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2112922897polaroidImage = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidImage",_loc2_,param1));
         addr72:
      }
   }
}

