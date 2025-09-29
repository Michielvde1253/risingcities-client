package net.bigpoint.cityrama.view.cityWheel.ui.components
{
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.model.cityWheel.events.CityWheelItemEvent;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigCityWheelBuffDTO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class CityWheelBuffItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _3226745icon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ConfigCityWheelBuffDTO;
      
      private var _dataDirty:Boolean;
      
      public function CityWheelBuffItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr48);
         }
         mx_internal::_document = this;
         if(!_loc2_)
         {
            this.width = 130;
            if(!_loc2_)
            {
               this.height = 60;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr48:
                  this.autoDrawBackground = false;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this.alpha = 1;
                     if(_loc1_ || _loc1_)
                     {
                        this.mxmlContent = [this._CityWheelBuffItemRenderer_Group1_c()];
                        if(_loc1_ || _loc1_)
                        {
                           addr87:
                           this.currentState = "normal";
                           if(!_loc2_)
                           {
                              addr92:
                              this.addEventListener("rollOver",this.___CityWheelBuffItemRenderer_ItemRenderer1_rollOver);
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        this.addEventListener("rollOut",this.___CityWheelBuffItemRenderer_ItemRenderer1_rollOut);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     states = [new State({
                        "name":"normal",
                        "overrides":[]
                     }),new State({
                        "name":"locked",
                        "overrides":[new SetProperty().initializeFromObject({
                           "name":"alpha",
                           "value":0.3
                        })]
                     })];
                  }
                  return;
               }
               §§goto(addr87);
            }
         }
         §§goto(addr92);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.data = param1;
            if(_loc2_ || _loc2_)
            {
               if(!RandomUtilities.isEqual(param1,this._data))
               {
                  if(!_loc3_)
                  {
                     this._dataDirty = true;
                     if(!(_loc3_ && _loc3_))
                     {
                        this._data = param1 as ConfigCityWheelBuffDTO;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr71);
         }
         invalidateProperties();
         addr71:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(_loc1_)
            {
               if(this._dataDirty)
               {
                  if(_loc1_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr51);
            }
            §§goto(addr48);
         }
         §§push(this.icon);
         §§push("buff_");
         if(!_loc2_)
         {
            §§push(§§pop() + this._data.gfxId);
         }
         §§pop().dynaBmpSourceName = §§pop();
         if(_loc1_)
         {
            addr48:
            this._dataDirty = false;
            §§goto(addr51);
         }
         addr51:
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            dispatchEvent(new CityWheelItemEvent(CityWheelItemEvent.ITEM_OVER,true,this.itemIndex));
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new CityWheelItemEvent(CityWheelItemEvent.ITEM_OUT,true));
         }
      }
      
      private function _CityWheelBuffItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._CityWheelBuffItemRenderer_VGroup1_c(),this._CityWheelBuffItemRenderer_BriskImageDynaLib2_c()];
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr67:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr67);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityWheelBuffItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr71);
            }
            addr66:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr71);
               }
            }
            §§goto(addr71);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._CityWheelBuffItemRenderer_HGroup1_c()];
            if(_loc2_)
            {
            }
            addr71:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _CityWheelBuffItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._CityWheelBuffItemRenderer_BriskImageDynaLib1_i()];
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr74);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         addr74:
         return _loc1_;
      }
      
      private function _CityWheelBuffItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(!_loc3_)
            {
               _loc1_.id = "icon";
               if(_loc2_)
               {
               }
               §§goto(addr73);
            }
            addr63:
            this.icon = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
            }
            addr73:
            BindingManager.executeBindings(this,"icon",this.icon);
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _CityWheelBuffItemRenderer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_citywheel";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "separator_main";
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            §§goto(addr58);
         }
         _loc1_.height = 60;
         if(_loc2_)
         {
            addr58:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr68);
               }
            }
            §§goto(addr68);
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      public function ___CityWheelBuffItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.rollOverHandler(param1);
         }
      }
      
      public function ___CityWheelBuffItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.rollOutHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3226745icon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._3226745icon = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         addr68:
      }
   }
}

