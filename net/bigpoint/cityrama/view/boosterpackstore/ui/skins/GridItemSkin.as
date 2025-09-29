package net.bigpoint.cityrama.view.boosterpackstore.ui.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.components.GridItemComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.Group;
   import spark.skins.SparkSkin;
   
   public class GridItemSkin extends SparkSkin implements IStateClient2
   {
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _292147534costGroup:Group;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var _2126080670priceIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:GridItemComponent;
      
      public function GridItemSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(!(_loc1_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
                  this.width = 120;
                  if(_loc2_)
                  {
                     this.height = 150;
                     if(_loc1_)
                     {
                     }
                     addr78:
                     this.addEventListener("creationComplete",this.___GridItemSkin_SparkSkin1_creationComplete);
                     if(!(_loc1_ && _loc2_))
                     {
                        states = [new State({
                           "name":"up",
                           "overrides":[]
                        }),new State({
                           "name":"normal",
                           "overrides":[]
                        }),new State({
                           "name":"over",
                           "overrides":[new SetProperty().initializeFromObject({
                              "target":"infoIcon",
                              "name":"dynaBmpSourceName",
                              "value":"architect_icon_detailinfo_mouseover"
                           })]
                        }),new State({
                           "name":"down",
                           "overrides":[]
                        }),new State({
                           "name":"disabled",
                           "overrides":[]
                        })];
                     }
                  }
                  addr73:
                  this.currentState = "up";
                  if(_loc2_)
                  {
                     §§goto(addr78);
                  }
               }
               return;
            }
         }
         this.mxmlContent = [this._GridItemSkin_Group1_c()];
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr73);
         }
         §§goto(addr78);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
               return;
            }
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
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            TweenMax.to(this.infoIcon,0,{"glowFilter":{
               "color":13475921,
               "alpha":1,
               "blurX":2,
               "blurY":2,
               "strength":20
            }});
            if(_loc2_)
            {
            }
            §§goto(addr72);
         }
         TweenMax.to(this.image,0,{"glowFilter":{
            "color":15984814,
            "alpha":1,
            "blurX":2,
            "blurY":2,
            "strength":20
         }});
         addr72:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(_loc2_)
            {
               if(this.costGroup)
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(this.hostComponent);
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(§§pop().showPrice);
                        if(_loc2_)
                        {
                           if(§§pop())
                           {
                              if(_loc2_)
                              {
                                 this.costGroup.includeInLayout = true;
                                 if(!_loc1_)
                                 {
                                    this.costGroup.visible = true;
                                    if(_loc2_)
                                    {
                                    }
                                 }
                              }
                              addr82:
                              §§push(this.infoIcon);
                              if(_loc2_ || _loc2_)
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc1_)
                                    {
                                       §§push(this.hostComponent);
                                    }
                                 }
                              }
                              §§push(true);
                              if(_loc2_)
                              {
                                 §§pop().visible = §§pop();
                                 if(_loc2_)
                                 {
                                 }
                              }
                              else
                              {
                                 addr156:
                                 §§pop().visible = §§pop();
                              }
                           }
                           else
                           {
                              this.costGroup.includeInLayout = false;
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 this.costGroup.visible = false;
                                 if(_loc2_)
                                 {
                                    §§goto(addr82);
                                 }
                                 addr153:
                                 §§goto(addr156);
                                 §§push(this.infoIcon);
                                 §§push(false);
                              }
                           }
                           addr125:
                        }
                        addr97:
                        if(§§pop())
                        {
                           if(!_loc1_)
                           {
                              §§push(this.infoIcon);
                              if(!_loc1_)
                              {
                                 §§push(true);
                                 if(!_loc1_)
                                 {
                                    §§pop().includeInLayout = §§pop();
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr125);
                                 }
                                 addr150:
                                 §§pop().includeInLayout = §§pop();
                                 if(!_loc1_)
                                 {
                                    §§goto(addr153);
                                 }
                              }
                           }
                        }
                        else
                        {
                           §§push(this.infoIcon);
                           if(!(_loc1_ && _loc1_))
                           {
                              addr142:
                              §§push(false);
                              if(_loc2_ || _loc1_)
                              {
                                 §§goto(addr150);
                              }
                              §§goto(addr156);
                           }
                        }
                        §§goto(addr153);
                     }
                     §§goto(addr97);
                     §§push(§§pop().showInfoIcon);
                  }
               }
            }
            §§push(this.infoIcon);
            if(_loc2_ || _loc2_)
            {
               §§goto(addr82);
            }
            else
            {
               §§goto(addr142);
            }
         }
      }
      
      private function _GridItemSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._GridItemSkin_Group2_i(),this._GridItemSkin_BriskImageDynaLib3_i(),this._GridItemSkin_BriskImageDynaLib4_i(),this._GridItemSkin_BriskImageDynaLib5_i(),this._GridItemSkin_BriskMCDynaLib1_c()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _GridItemSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.bottom = 2;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._GridItemSkin_BriskImageDynaLib1_c(),this._GridItemSkin_BriskImageDynaLib2_i(),this._GridItemSkin_LocaLabel1_i()];
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "costGroup";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr105);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr89);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            addr89:
            this.costGroup = _loc1_;
            if(_loc2_ || _loc3_)
            {
               BindingManager.executeBindings(this,"costGroup",this.costGroup);
            }
            §§goto(addr105);
         }
         addr105:
         return _loc1_;
      }
      
      private function _GridItemSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr79);
            }
            _loc1_.dynaBmpSourceName = "architect_postit_price";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               addr76:
               _loc1_.document = this;
               §§goto(addr79);
            }
         }
         addr79:
         return _loc1_;
      }
      
      private function _GridItemSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!_loc3_)
            {
               _loc1_.bottom = 6;
               if(_loc2_)
               {
                  _loc1_.left = 14;
                  if(_loc2_)
                  {
                     _loc1_.id = "priceIcon";
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     addr68:
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                        addr78:
                        this.priceIcon = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                     BindingManager.executeBindings(this,"priceIcon",this.priceIcon);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr68);
               }
            }
            §§goto(addr78);
         }
         return _loc1_;
      }
      
      private function _GridItemSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "priceLabel";
            if(_loc3_)
            {
            }
            §§goto(addr94);
         }
         _loc1_.bottom = 9;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.right = 15;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.text = "00.000.000";
               if(!_loc2_)
               {
                  _loc1_.id = "itemLabel";
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr77:
                  _loc1_.document = this;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr94);
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr77);
                  }
               }
               §§goto(addr94);
            }
            §§goto(addr104);
         }
         addr94:
         this.itemLabel = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr104:
            BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
         }
         return _loc1_;
      }
      
      private function _GridItemSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_storagePopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.top = 6;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr85);
               }
               addr74:
               this.backgroundPrint = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
            §§goto(addr79);
         }
         _loc1_.id = "backgroundPrint";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  addr79:
                  BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
                  addr85:
                  return _loc1_;
               }
            }
         }
         §§goto(addr74);
      }
      
      private function _GridItemSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(_loc3_)
            {
               _loc1_.verticalCenter = -12;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr62);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.id = "image";
               if(_loc3_ || _loc3_)
               {
                  addr62:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                     §§goto(addr94);
                  }
                  this.image = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr62);
         }
         addr94:
         BindingManager.executeBindings(this,"image",this.image);
         return _loc1_;
      }
      
      private function _GridItemSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.bottom = 43;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.right = 15;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.dynaBmpSourceName = "architect_icon_detailinfo";
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr81:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr93:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr108);
            }
            this.infoIcon = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr108);
            }
            addr108:
            BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
            return _loc1_;
         }
         _loc1_.id = "infoIcon";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr81);
         }
         §§goto(addr93);
      }
      
      private function _GridItemSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.top = 0;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(_loc3_)
         {
            addr69:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr74:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      public function ___GridItemSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get backgroundPrint() : BriskImageDynaLib
      {
         return this._1299216927backgroundPrint;
      }
      
      public function set backgroundPrint(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1299216927backgroundPrint;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1299216927backgroundPrint = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get costGroup() : Group
      {
         return this._292147534costGroup;
      }
      
      public function set costGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._292147534costGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._292147534costGroup = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costGroup",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get image() : BriskImageDynaLib
      {
         return this._100313435image;
      }
      
      public function set image(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._100313435image;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._100313435image = param1;
                  if(_loc3_ && Boolean(param1))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoIcon() : BriskImageDynaLib
      {
         return this._177606215infoIcon;
      }
      
      public function set infoIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._177606215infoIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._177606215infoIcon = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
            }
         }
         addr73:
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
               if(_loc4_ || _loc3_)
               {
                  this._2135689121itemLabel = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get priceIcon() : BriskImageDynaLib
      {
         return this._2126080670priceIcon;
      }
      
      public function set priceIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2126080670priceIcon;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2126080670priceIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceIcon",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : GridItemComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:GridItemComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._213507019hostComponent = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
         }
      }
   }
}

