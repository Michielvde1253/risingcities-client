package net.bigpoint.cityrama.view.shopBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class StorageInterestItemRendered extends ItemRenderer
   {
      private var _100313435image:BriskImageDynaLib;
      
      private var _1478417739itemAmount:LocaLabel;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:GoodObjectVo;
      
      public function StorageInterestItemRendered()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr62);
         }
         mx_internal::_document = this;
         if(_loc2_)
         {
            this.autoDrawBackground = false;
            if(!_loc1_)
            {
               this.mxmlContent = [this._StorageInterestItemRendered_StickyNoteComponent1_c(),this._StorageInterestItemRendered_Group1_c()];
               if(_loc1_ && Boolean(this))
               {
               }
            }
            §§goto(addr62);
         }
         addr62:
         this.addEventListener("creationComplete",this.___StorageInterestItemRendered_ItemRenderer1_creationComplete);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && Boolean(param1))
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            invalidateProperties();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._data = param1 as GoodObjectVo;
            if(_loc2_)
            {
            }
            §§goto(addr24);
         }
         invalidateProperties();
         addr24:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            if(this._data)
            {
               if(!_loc2_)
               {
                  §§push(this.image);
                  §§push("small_");
                  if(_loc1_)
                  {
                     §§push(§§pop() + this._data.gfxId);
                  }
                  §§pop().dynaBmpSourceName = §§pop();
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this.itemLabel.text = ResourceManager.getInstance().getString(String("rcl.goods.goodname"),"rcl.goods.goodname." + this._data.gfxId);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        this.itemAmount.text = this._data.playerStock.toString();
                     }
                  }
               }
            }
         }
      }
      
      private function _StorageInterestItemRendered_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 200;
            if(!_loc3_)
            {
               _loc1_.height = 80;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.top = -8;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr86:
                  _loc1_.document = this;
               }
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._StorageInterestItemRendered_Array2_c);
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr86);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _StorageInterestItemRendered_Array2_c() : Array
      {
         return [this._StorageInterestItemRendered_VGroup1_c()];
      }
      
      private function _StorageInterestItemRendered_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 100;
            if(!_loc2_)
            {
               _loc1_.right = 10;
               if(_loc3_)
               {
                  _loc1_.horizontalAlign = "left";
                  if(!_loc2_)
                  {
                     _loc1_.top = -10;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr68);
            }
         }
         _loc1_.mxmlContent = [this._StorageInterestItemRendered_LocaLabel1_i(),this._StorageInterestItemRendered_HGroup1_c()];
         if(_loc3_)
         {
            addr68:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr73:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _StorageInterestItemRendered_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "priceLabel";
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "itemLabel";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr80);
            }
            addr69:
            this.itemLabel = _loc1_;
            if(!_loc2_)
            {
               BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
            }
            §§goto(addr80);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            addr80:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _StorageInterestItemRendered_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.width = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "left";
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr75);
         }
         _loc1_.mxmlContent = [this._StorageInterestItemRendered_BriskImageDynaLib1_c(),this._StorageInterestItemRendered_LocaLabel2_i()];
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
         addr75:
         return _loc1_;
      }
      
      private function _StorageInterestItemRendered_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr64:
            _loc1_.document = this;
            §§goto(addr67);
         }
         _loc1_.dynaBmpSourceName = "product_icon";
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            addr67:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _StorageInterestItemRendered_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "priceLabel";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.id = "itemAmount";
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr73:
                  this.itemAmount = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr89);
            }
            BindingManager.executeBindings(this,"itemAmount",this.itemAmount);
            §§goto(addr89);
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr73);
         }
         addr89:
         return _loc1_;
      }
      
      private function _StorageInterestItemRendered_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._StorageInterestItemRendered_BriskImageDynaLib2_c(),this._StorageInterestItemRendered_BriskImageDynaLib3_i()];
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _StorageInterestItemRendered_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr59);
         }
         _loc1_.dynaBmpSourceName = "ressource_cardboard_mini";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr59:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr69:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _StorageInterestItemRendered_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_smallGoodIcons";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.id = "image";
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  addr93:
                  BindingManager.executeBindings(this,"image",this.image);
               }
               addr83:
               this.image = _loc1_;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr93);
               }
            }
            §§goto(addr99);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr83);
         }
         addr99:
         return _loc1_;
      }
      
      public function ___StorageInterestItemRendered_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get image() : BriskImageDynaLib
      {
         return this._100313435image;
      }
      
      public function set image(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._100313435image;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._100313435image = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemAmount() : LocaLabel
      {
         return this._1478417739itemAmount;
      }
      
      public function set itemAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1478417739itemAmount;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1478417739itemAmount = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemAmount",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemLabel() : LocaLabel
      {
         return this._2135689121itemLabel;
      }
      
      public function set itemLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2135689121itemLabel;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2135689121itemLabel = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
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
   }
}

