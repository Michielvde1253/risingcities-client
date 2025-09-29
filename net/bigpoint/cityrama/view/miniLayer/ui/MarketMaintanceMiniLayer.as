package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flash.events.Event;
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class MarketMaintanceMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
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
      
      private var _1480909402acceptButton:MultistateButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _3321844line:BriskImageDynaLib;
      
      private var _273241018mainGroup:VGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function MarketMaintanceMiniLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
                  this.width = 540;
                  if(_loc2_ || _loc2_)
                  {
                     this.height = 313;
                     if(!_loc1_)
                     {
                        this.showAttentionSign = true;
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  addr93:
                  this.addEventListener("creationComplete",this.___MarketMaintanceMiniLayer_MiniLayerWindow1_creationComplete);
               }
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._MarketMaintanceMiniLayer_Array1_c);
               if(_loc2_ || _loc2_)
               {
                  this.addEventListener("addedToStage",this.___MarketMaintanceMiniLayer_MiniLayerWindow1_addedToStage);
                  if(!_loc1_)
                  {
                     §§goto(addr93);
                  }
               }
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleAddedPlace() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.title = ResourceManager.getInstance().getString(String("rcl.miniLayer.marketmaintance"),String("rcl.miniLayer.marketmaintance.title"));
         }
      }
      
      private function handleCreationCompletePlace(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            addr64:
            §§push(this.acceptButton);
            if(_loc2_ || _loc3_)
            {
               §§push(ResourceManager.getInstance());
               if(_loc2_ || Boolean(param1))
               {
                  §§push(§§pop().getString(String("rcl.miniLayer.marketmaintance"),String("rcl.miniLayer.marketmaintance.button")));
                  if(!_loc3_)
                  {
                     §§pop().label = §§pop();
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                     §§goto(addr100);
                  }
                  §§goto(addr80);
               }
               addr66:
               addr80:
               §§pop().toolTip = §§pop();
               if(_loc2_ || Boolean(param1))
               {
                  this.flavourText.text = ResourceManager.getInstance().getString(String("rcl.miniLayer.marketmaintance"),String("rcl.miniLayer.marketmaintance.flavour"));
               }
               addr100:
               return;
               §§push(§§pop().getString(String("rcl.tooltips.marketmaintance"),String("rcl.tooltips.miniLayer.marketmaintance.button")));
            }
            §§goto(addr66);
            §§push(ResourceManager.getInstance());
         }
         §§goto(addr64);
         §§push(this.acceptButton);
      }
      
      private function _MarketMaintanceMiniLayer_Array1_c() : Array
      {
         return [this._MarketMaintanceMiniLayer_VGroup1_i()];
      }
      
      private function _MarketMaintanceMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.paddingTop = 45;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.paddingBottom = 45;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_)
                     {
                     }
                  }
                  addr121:
                  BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
               }
               _loc1_.mxmlContent = [this._MarketMaintanceMiniLayer_LocaLabel1_i(),this._MarketMaintanceMiniLayer_BriskImageDynaLib1_i(),this._MarketMaintanceMiniLayer_Group1_c(),this._MarketMaintanceMiniLayer_MultistateButton1_i()];
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "mainGroup";
                  if(_loc2_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                     addr111:
                     this.mainGroup = _loc1_;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr121);
               }
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr111);
            }
            §§goto(addr121);
         }
         return _loc1_;
      }
      
      private function _MarketMaintanceMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.height = 66;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 90;
               if(!_loc2_)
               {
                  _loc1_.styleName = "miniLayerFlavourText";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.id = "flavourText";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        addr79:
                        this.flavourText = _loc1_;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               §§goto(addr95);
            }
            §§goto(addr89);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr79);
         }
         addr89:
         BindingManager.executeBindings(this,"flavourText",this.flavourText);
         addr95:
         return _loc1_;
      }
      
      private function _MarketMaintanceMiniLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "head_line_long";
               if(!_loc2_)
               {
                  _loc1_.id = "line";
                  if(!(_loc2_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               addr77:
               BindingManager.executeBindings(this,"line",this.line);
            }
            this.line = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr77);
            }
         }
         return _loc1_;
      }
      
      private function _MarketMaintanceMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.height = 28;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _MarketMaintanceMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 204;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr99:
            BindingManager.executeBindings(this,"acceptButton",this.acceptButton);
            §§goto(addr105);
         }
         _loc1_.imageNameLeft = "icon_attention";
         if(_loc3_ || Boolean(this))
         {
            _loc1_.libNameLeft = "gui_popups_miniLayer";
            if(_loc3_)
            {
               _loc1_.id = "acceptButton";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr89:
                  this.acceptButton = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr105);
               }
               addr105:
               return _loc1_;
            }
         }
         §§goto(addr99);
      }
      
      public function ___MarketMaintanceMiniLayer_MiniLayerWindow1_addedToStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.handleAddedPlace();
         }
      }
      
      public function ___MarketMaintanceMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleCreationCompletePlace(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get acceptButton() : MultistateButton
      {
         return this._1480909402acceptButton;
      }
      
      public function set acceptButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1480909402acceptButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1480909402acceptButton = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"acceptButton",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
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
               if(_loc3_ && _loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._800887486flavourText = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr54);
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get line() : BriskImageDynaLib
      {
         return this._3321844line;
      }
      
      public function set line(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3321844line;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._3321844line = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"line",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._273241018mainGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._273241018mainGroup = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
         }
      }
   }
}

