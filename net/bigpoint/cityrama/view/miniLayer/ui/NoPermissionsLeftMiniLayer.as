package net.bigpoint.cityrama.view.miniLayer.ui
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.view.architectBook.ui.components.GridItemComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class NoPermissionsLeftMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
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
      
      private var _1271589544buyButton:MultistateButton;
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _3242771item:GridItemComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:BlueprintVo;
      
      private var _dataDirty:Boolean;
      
      public function NoPermissionsLeftMiniLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(!(_loc2_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr85);
         }
         this.width = 540;
         if(!_loc2_)
         {
            this.height = 313;
            if(_loc1_ || _loc1_)
            {
               this.showAttentionSign = true;
               if(_loc1_ || _loc1_)
               {
                  this.mxmlContentFactory = new DeferredInstanceFromFunction(this._NoPermissionsLeftMiniLayer_Array1_c);
                  if(!_loc2_)
                  {
                     §§goto(addr85);
                  }
               }
            }
         }
         addr85:
         this.addEventListener("creationComplete",this.___NoPermissionsLeftMiniLayer_MiniLayerWindow1_creationComplete);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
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
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.title = LocaUtils.getString("rcl.miniLayer.permission","rcl.miniLayer.permission.title");
            if(_loc2_ || _loc2_)
            {
               this.flavourLabel.text = LocaUtils.getString("rcl.miniLayer.permission","rcl.miniLayer.permission.flavour");
               if(_loc2_)
               {
                  this.buyButton.toolTip = LocaUtils.getString("rcl.miniLayer.permission","rcl.miniLayer.permission.button.ok.tooltip");
               }
            }
         }
      }
      
      public function set data(param1:BlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._data = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               this._dataDirty = true;
               if(!_loc3_)
               {
                  invalidateProperties();
               }
            }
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
               §§push(this._dataDirty);
               if(_loc1_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(!_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc1_ || _loc1_)
                        {
                        }
                     }
                  }
                  §§pop();
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(Boolean(this._data));
                  }
               }
               if(§§pop())
               {
                  if(_loc1_ || _loc2_)
                  {
                     this._dataDirty = false;
                     if(_loc1_ || _loc1_)
                     {
                        this.item.data = this._data;
                        if(_loc1_)
                        {
                        }
                     }
                     §§push(this.buyButton);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§pop().label = LocaUtils.getThousendSeperatedNumber(this._data.price);
                        if(_loc1_)
                        {
                           §§push(this.buyButton);
                           if(_loc1_ || _loc2_)
                           {
                              §§push(this._data);
                              if(_loc1_)
                              {
                                 §§pop().priceToConfirm = §§pop().price;
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                              }
                              addr145:
                              §§push(§§pop().userCanAfford);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§push(!§§pop());
                                 if(_loc2_)
                                 {
                                 }
                                 addr176:
                                 §§pop().showSparkle = §§pop();
                              }
                              §§pop().showPlus = §§pop();
                              if(_loc1_ || _loc2_)
                              {
                              }
                           }
                        }
                     }
                     addr136:
                     §§push(this._data);
                     if(_loc1_ || Boolean(this))
                     {
                        §§goto(addr145);
                     }
                     §§goto(addr176);
                     §§push(§§pop().userCanAfford);
                  }
               }
               return;
            }
            §§push(this.buyButton);
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr136);
            }
            addr173:
            §§goto(addr136);
            §§push(this._data);
         }
         §§goto(addr173);
         §§push(this.buyButton);
      }
      
      private function _NoPermissionsLeftMiniLayer_Array1_c() : Array
      {
         return [this._NoPermissionsLeftMiniLayer_VGroup1_c()];
      }
      
      private function _NoPermissionsLeftMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr51);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && _loc3_))
         {
            addr51:
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.top = 10;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.gap = 10;
                  if(_loc3_)
                  {
                  }
                  addr94:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr107);
               }
               §§goto(addr104);
            }
            _loc1_.mxmlContent = [this._NoPermissionsLeftMiniLayer_HGroup1_c(),this._NoPermissionsLeftMiniLayer_Group1_c(),this._NoPermissionsLeftMiniLayer_HGroup2_c()];
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr94);
            }
            addr104:
            _loc1_.document = this;
            addr107:
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _NoPermissionsLeftMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._NoPermissionsLeftMiniLayer_LocaLabel1_i()];
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr76:
                  _loc1_.document = this;
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr76);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _NoPermissionsLeftMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "miniLayerFlavourText";
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(!_loc2_)
               {
                  _loc1_.maxWidth = 400;
                  if(!_loc2_)
                  {
                     _loc1_.id = "flavourLabel";
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && _loc3_)
                           {
                           }
                           addr79:
                           BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
                        }
                        addr74:
                        this.flavourLabel = _loc1_;
                        if(!_loc2_)
                        {
                           §§goto(addr79);
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr74);
            }
            §§goto(addr79);
         }
         return _loc1_;
      }
      
      private function _NoPermissionsLeftMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 120;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._NoPermissionsLeftMiniLayer_GridItemComponent1_i(),this._NoPermissionsLeftMiniLayer_BriskImageDynaLib1_c()];
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr71);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _NoPermissionsLeftMiniLayer_GridItemComponent1_i() : GridItemComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GridItemComponent = new GridItemComponent();
         if(_loc2_)
         {
            _loc1_.showPrice = false;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.showInfoIcon = false;
               if(_loc2_)
               {
                  _loc1_.showStickyTape = false;
                  if(_loc2_)
                  {
                  }
                  addr88:
                  BindingManager.executeBindings(this,"item",this.item);
                  §§goto(addr94);
               }
               _loc1_.id = "item";
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr73);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  addr73:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr94:
                  return _loc1_;
               }
               §§goto(addr88);
            }
         }
         this.item = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr88);
      }
      
      private function _NoPermissionsLeftMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.left = -15;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.dynaBmpSourceName = "infolayer_icon_attention";
                  if(_loc3_)
                  {
                  }
                  addr69:
                  _loc1_.document = this;
               }
               _loc1_.dynaLibName = "gui_infield_gui_infolayer";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        §§goto(addr69);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _NoPermissionsLeftMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._NoPermissionsLeftMiniLayer_MultistateButton1_i()];
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr70);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               addr70:
               _loc1_.document = this;
               §§goto(addr73);
            }
         }
         addr73:
         return _loc1_;
      }
      
      private function _NoPermissionsLeftMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 200;
            if(_loc2_)
            {
            }
            addr51:
            _loc1_.id = "buyButton";
            if(_loc2_)
            {
               addr56:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr78);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               addr78:
               this.buyButton = _loc1_;
               if(!_loc3_)
               {
                  addr83:
                  BindingManager.executeBindings(this,"buyButton",this.buyButton);
               }
               return _loc1_;
            }
            §§goto(addr83);
         }
         _loc1_.useConfirmation = true;
         if(!_loc3_)
         {
            _loc1_.libNameRight = "gui_resources_icons";
            if(!_loc3_)
            {
               _loc1_.imageNameRight = "dd_button_icon";
               if(_loc2_)
               {
               }
            }
            §§goto(addr56);
         }
         §§goto(addr51);
      }
      
      public function ___NoPermissionsLeftMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buyButton() : MultistateButton
      {
         return this._1271589544buyButton;
      }
      
      public function set buyButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1271589544buyButton;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1271589544buyButton = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buyButton",_loc2_,param1));
         addr72:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._949820541flavourLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get item() : GridItemComponent
      {
         return this._3242771item;
      }
      
      public function set item(param1:GridItemComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3242771item;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._3242771item = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"item",_loc2_,param1));
               }
            }
         }
      }
   }
}

