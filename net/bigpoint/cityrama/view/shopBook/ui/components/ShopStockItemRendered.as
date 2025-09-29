package net.bigpoint.cityrama.view.shopBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.model.good.vo.ShopStockGoodVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ShopStockItemRendered extends ItemRenderer
   {
      private var _398367733checkMark:BriskImageDynaLib;
      
      private var _607253902frameBG:BriskImageDynaLib;
      
      private var _1484033980goodContainer:Group;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _1478417739itemAmount:LocaLabel;
      
      private var _1131509414progressBar:ShopItemProgress;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ShopStockGoodVo;
      
      public function ShopStockItemRendered()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
            if(_loc2_ || _loc1_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.autoDrawBackground = false;
                  if(_loc2_)
                  {
                  }
               }
               this.mxmlContent = [this._ShopStockItemRendered_HGroup1_c()];
               if(_loc2_ || _loc1_)
               {
               }
               §§goto(addr75);
            }
         }
         this.addEventListener("creationComplete",this.___ShopStockItemRendered_ItemRenderer1_creationComplete);
         addr75:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            invalidateProperties();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._data = param1 as ShopStockGoodVo;
            if(_loc3_)
            {
               invalidateProperties();
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._data);
            if(_loc2_ || _loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§push(this.image);
                     §§push("small_");
                     if(_loc2_ || _loc2_)
                     {
                        §§push(§§pop() + this._data.goodVo.gfxId);
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                     if(!_loc1_)
                     {
                        addr166:
                        §§push(this.itemAmount);
                        §§push(this._data.stockCurrent + " / ");
                        if(!(_loc1_ && _loc2_))
                        {
                           §§push(§§pop() + this._data.stockMax);
                        }
                        §§pop().text = §§pop();
                        if(!_loc1_)
                        {
                           this.progressBar.progress = this._data.stockCurrent / this._data.stockMax;
                           if(_loc2_ || _loc1_)
                           {
                              §§push(this._data);
                           }
                        }
                        this.frameBG.dynaBmpSourceName = "needframe_bg_green";
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  this.goodContainer.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.shopBook"),String("rcl.tooltips.shopBook.empty"));
                  addr133:
                  if(_loc1_ && _loc2_)
                  {
                     §§goto(addr166);
                  }
               }
               §§goto(addr174);
            }
            if(§§pop().stockCurrent == 0)
            {
               if(!_loc1_)
               {
                  §§push(this.checkMark);
                  if(_loc2_)
                  {
                     §§push("checkmark_gray");
                     if(!(_loc1_ && _loc1_))
                     {
                        §§pop().dynaBmpSourceName = §§pop();
                        if(!_loc1_)
                        {
                           §§push(this.frameBG);
                           if(!_loc1_)
                           {
                              §§push("needframe_bg_grey");
                              if(_loc2_)
                              {
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(_loc1_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr166);
                        }
                     }
                     §§goto(addr174);
                  }
                  §§goto(addr163);
               }
               §§goto(addr133);
            }
            else
            {
               §§push(this.checkMark);
            }
            addr163:
            §§pop().dynaBmpSourceName = §§pop();
            if(_loc2_)
            {
               §§goto(addr166);
            }
            addr174:
            return;
            §§push("checkmark_green");
         }
         this.setTooltips();
         §§goto(addr174);
      }
      
      private function setTooltips() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Number = Math.abs(this._data.consumeAmount);
         §§push(ResourceManager.getInstance().getString(String("rcl.goods.goodname"),String("rcl.goods.goodname." + this._data.goodVo.localeId)));
         if(!_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!_loc4_)
         {
            this.progressBar.toolTip = StringUtil.substitute(ResourceManager.getInstance().getString(String("rcl.tooltips.shopBook"),String("rcl.tooltips.shopBook.consumeInfo")),_loc1_,_loc2_);
         }
      }
      
      private function _ShopStockItemRendered_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._ShopStockItemRendered_Group1_i(),this._ShopStockItemRendered_VGroup1_c()];
               if(_loc3_ && Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _ShopStockItemRendered_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.left = 0;
            if(_loc2_)
            {
               _loc1_.width = 90;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.height = 71;
                  if(_loc2_)
                  {
                  }
                  addr96:
                  BindingManager.executeBindings(this,"goodContainer",this.goodContainer);
               }
               addr64:
               _loc1_.id = "goodContainer";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr91:
                  this.goodContainer = _loc1_;
                  if(_loc2_)
                  {
                     §§goto(addr96);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._ShopStockItemRendered_BriskImageDynaLib1_c(),this._ShopStockItemRendered_BriskImageDynaLib2_i(),this._ShopStockItemRendered_BriskImageDynaLib3_i(),this._ShopStockItemRendered_BriskImageDynaLib4_i()];
         if(_loc2_)
         {
            §§goto(addr64);
         }
         §§goto(addr91);
      }
      
      private function _ShopStockItemRendered_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc2_ && Boolean(this))
            {
            }
            addr77:
            _loc1_.document = this;
            §§goto(addr80);
         }
         _loc1_.dynaBmpSourceName = "needframe_open";
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr80:
               return _loc1_;
            }
         }
         §§goto(addr77);
      }
      
      private function _ShopStockItemRendered_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "needframe_bg_grey";
               if(_loc3_)
               {
               }
               addr56:
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.id = "frameBG";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr76);
               }
            }
            _loc1_.verticalCenter = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr56);
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               addr76:
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr93:
                  this.frameBG = _loc1_;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr103:
                     BindingManager.executeBindings(this,"frameBG",this.frameBG);
                  }
               }
               return _loc1_;
            }
            §§goto(addr103);
         }
         §§goto(addr93);
      }
      
      private function _ShopStockItemRendered_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_smallGoodIcons";
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  addr56:
                  _loc1_.smoothing = true;
                  if(_loc2_)
                  {
                  }
                  addr88:
                  _loc1_.document = this;
                  if(!(_loc3_ && _loc2_))
                  {
                     addr98:
                     this.image = _loc1_;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr109);
                  }
               }
               §§goto(addr103);
            }
            _loc1_.maintainAspectRation = true;
            if(_loc2_)
            {
               _loc1_.id = "image";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr88);
                     }
                  }
                  §§goto(addr98);
               }
               addr103:
               BindingManager.executeBindings(this,"image",this.image);
               addr109:
               return _loc1_;
            }
            §§goto(addr98);
         }
         _loc1_.maxWidth = 60;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.maxHeight = 52;
            if(_loc2_)
            {
            }
            §§goto(addr56);
         }
         §§goto(addr98);
      }
      
      private function _ShopStockItemRendered_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "checkmark_gray";
               if(_loc3_)
               {
               }
            }
            §§goto(addr105);
         }
         _loc1_.top = 0;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.right = 0;
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "checkMark";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr105);
                  }
               }
               addr89:
               this.checkMark = _loc1_;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr105);
            }
            BindingManager.executeBindings(this,"checkMark",this.checkMark);
            §§goto(addr105);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr89);
         }
         addr105:
         return _loc1_;
      }
      
      private function _ShopStockItemRendered_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               §§goto(addr81);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
            _loc1_.height = 71;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.mxmlContent = [this._ShopStockItemRendered_ShopItemProgress1_i(),this._ShopStockItemRendered_LocaLabel1_i()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr81);
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _ShopStockItemRendered_ShopItemProgress1_i() : ShopItemProgress
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ShopItemProgress = new ShopItemProgress();
         if(!_loc2_)
         {
            _loc1_.width = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "progressBar";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     addr64:
                     BindingManager.executeBindings(this,"progressBar",this.progressBar);
                  }
               }
            }
            this.progressBar = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr64);
            }
         }
         return _loc1_;
      }
      
      private function _ShopStockItemRendered_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "priceLabel";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "itemAmount";
               if(_loc2_ || _loc2_)
               {
               }
               addr78:
               BindingManager.executeBindings(this,"itemAmount",this.itemAmount);
               §§goto(addr84);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr84:
                  return _loc1_;
               }
               §§goto(addr78);
            }
         }
         this.itemAmount = _loc1_;
         if(_loc3_ && Boolean(this))
         {
         }
         §§goto(addr78);
      }
      
      public function ___ShopStockItemRendered_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get checkMark() : BriskImageDynaLib
      {
         return this._398367733checkMark;
      }
      
      public function set checkMark(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._398367733checkMark;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._398367733checkMark = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"checkMark",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get frameBG() : BriskImageDynaLib
      {
         return this._607253902frameBG;
      }
      
      public function set frameBG(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._607253902frameBG;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._607253902frameBG = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"frameBG",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get goodContainer() : Group
      {
         return this._1484033980goodContainer;
      }
      
      public function set goodContainer(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1484033980goodContainer;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1484033980goodContainer = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodContainer",_loc2_,param1));
         addr68:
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
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._100313435image = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
                  }
               }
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr51);
         }
         this._1478417739itemAmount = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemAmount",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : ShopItemProgress
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:ShopItemProgress) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1131509414progressBar;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1131509414progressBar = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

