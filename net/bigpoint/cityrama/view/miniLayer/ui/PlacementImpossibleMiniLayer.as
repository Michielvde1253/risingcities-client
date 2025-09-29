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
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class PlacementImpossibleMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && PlacementImpossibleMiniLayer))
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
      
      private var _1446441988acceptNoPlacement:MultistateButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _3321844line:BriskImageDynaLib;
      
      private var _273241018mainGroup:VGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function PlacementImpossibleMiniLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(!(_loc2_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc1_ || Boolean(this))
               {
                  this.width = 540;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr97:
               this.addEventListener("creationComplete",this.___PlacementImpossibleMiniLayer_MiniLayerWindow1_creationComplete);
            }
            this.height = 313;
            if(_loc1_)
            {
               this.showAttentionSign = true;
               if(_loc1_)
               {
                  this.mxmlContentFactory = new DeferredInstanceFromFunction(this._PlacementImpossibleMiniLayer_Array1_c);
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr97);
               }
            }
            this.addEventListener("addedToStage",this.___PlacementImpossibleMiniLayer_MiniLayerWindow1_addedToStage);
            if(!_loc2_)
            {
               §§goto(addr97);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr45);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || _loc3_)
            {
               return;
            }
         }
         addr45:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function handleAddedPlace() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.title = LocaUtils.getString("rcl.miniLayer.placement","rcl.miniLayer.placement.title");
         }
      }
      
      private function handleCreationCompletePlace(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(this.acceptNoPlacement);
            if(!_loc2_)
            {
               §§push(ResourceManager.getInstance());
               if(!_loc2_)
               {
                  addr66:
                  §§push(§§pop().getString(String("rcl.miniLayer.placement"),String("rcl.miniLayer.placement.button")));
                  if(_loc3_)
                  {
                     §§pop().label = §§pop();
                     if(_loc3_)
                     {
                        §§push(this.acceptNoPlacement);
                     }
                  }
                  §§pop().toolTip = §§pop();
               }
               addr59:
               §§goto(addr66);
               §§push(§§pop().getString(String("rcl.tooltips.miniLayer"),String("rcl.tooltips.miniLayer.placement.button")));
            }
            §§goto(addr59);
            §§push(ResourceManager.getInstance());
         }
      }
      
      private function _PlacementImpossibleMiniLayer_Array1_c() : Array
      {
         return [this._PlacementImpossibleMiniLayer_VGroup1_i()];
      }
      
      private function _PlacementImpossibleMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.paddingTop = 45;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.paddingBottom = 45;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr122);
               }
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._PlacementImpossibleMiniLayer_LocaLabel1_i(),this._PlacementImpossibleMiniLayer_BriskImageDynaLib1_i(),this._PlacementImpossibleMiniLayer_Group1_c(),this._PlacementImpossibleMiniLayer_MultistateButton1_i()];
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.id = "mainGroup";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr122);
                  }
               }
               §§goto(addr122);
            }
            addr112:
            this.mainGroup = _loc1_;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr122);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
               }
               addr122:
               BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
               return _loc1_;
            }
         }
         §§goto(addr112);
      }
      
      private function _PlacementImpossibleMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.height = 66;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 90;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr94);
            }
            §§goto(addr46);
         }
         _loc1_.styleName = "miniLayerFlavourText";
         if(_loc2_)
         {
            §§goto(addr46);
         }
         addr46:
         _loc1_.id = "flavourText";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr94);
            }
         }
         this.flavourText = _loc1_;
         if(_loc2_ || _loc2_)
         {
            BindingManager.executeBindings(this,"flavourText",this.flavourText);
         }
         addr94:
         return _loc1_;
      }
      
      private function _PlacementImpossibleMiniLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_miniLayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "head_line_long";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "line";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        addr92:
                        BindingManager.executeBindings(this,"line",this.line);
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr92);
               }
            }
            §§goto(addr98);
         }
         this.line = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr92);
         }
         addr98:
         return _loc1_;
      }
      
      private function _PlacementImpossibleMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 28;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr39);
         }
         _loc1_.document = this;
         addr39:
         return _loc1_;
      }
      
      private function _PlacementImpossibleMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.width = 204;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.imageNameLeft = "icon_attention";
               if(_loc3_)
               {
                  _loc1_.libNameLeft = "gui_popups_miniLayer";
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.id = "acceptNoPlacement";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr72:
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                     addr89:
                     this.acceptNoPlacement = _loc1_;
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr105);
                  }
               }
            }
            §§goto(addr99);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr72);
            }
            addr99:
            BindingManager.executeBindings(this,"acceptNoPlacement",this.acceptNoPlacement);
            addr105:
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      public function ___PlacementImpossibleMiniLayer_MiniLayerWindow1_addedToStage(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleAddedPlace();
         }
      }
      
      public function ___PlacementImpossibleMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleCreationCompletePlace(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get acceptNoPlacement() : MultistateButton
      {
         return this._1446441988acceptNoPlacement;
      }
      
      public function set acceptNoPlacement(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1446441988acceptNoPlacement;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1446441988acceptNoPlacement = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"acceptNoPlacement",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._800887486flavourText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._800887486flavourText = param1;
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get line() : BriskImageDynaLib
      {
         return this._3321844line;
      }
      
      public function set line(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3321844line;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._3321844line = param1;
                  if(_loc4_ || _loc3_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"line",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._273241018mainGroup;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._273241018mainGroup = param1;
         if(_loc3_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
   }
}

