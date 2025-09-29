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
   
   public class GridItemNormalSkin extends SparkSkin implements IStateClient2
   {
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _292147534costGroup:Group;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var _1844873785newIcon:BriskImageDynaLib;
      
      private var _2126080670priceIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:GridItemComponent;
      
      public function GridItemNormalSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.width = 120;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr53:
                  this.currentState = "up";
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr70);
                  }
               }
               §§goto(addr44);
            }
            this.height = 150;
            if(_loc2_)
            {
               addr44:
               this.mxmlContent = [this._GridItemNormalSkin_Group1_c(),this._GridItemNormalSkin_BriskImageDynaLib6_i()];
               if(_loc2_)
               {
                  §§goto(addr53);
               }
               §§goto(addr70);
            }
            §§goto(addr53);
         }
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
         addr70:
         this.addEventListener("creationComplete",this.___GridItemNormalSkin_SparkSkin1_creationComplete);
         if(_loc2_)
         {
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr53);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr53:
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
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            TweenMax.to(this.infoIcon,0,{"glowFilter":{
               "color":2204858,
               "alpha":1,
               "blurX":2,
               "blurY":2,
               "strength":20
            }});
            if(!(_loc3_ && Boolean(param1)))
            {
               TweenMax.to(this.image,0,{"glowFilter":{
                  "color":11462643,
                  "alpha":1,
                  "blurX":2,
                  "blurY":2,
                  "strength":20
               }});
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
            if(_loc1_)
            {
               if(this.costGroup)
               {
                  if(_loc1_)
                  {
                     §§push(this.hostComponent);
                     if(_loc1_)
                     {
                        §§push(§§pop().showPrice);
                        if(_loc1_)
                        {
                           if(§§pop())
                           {
                              if(_loc1_)
                              {
                                 this.costGroup.includeInLayout = true;
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    this.costGroup.visible = true;
                                    if(_loc1_ || _loc1_)
                                    {
                                    }
                                    addr69:
                                    §§push(this.infoIcon);
                                    if(!_loc2_)
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§push(this.hostComponent);
                                          }
                                       }
                                    }
                                    §§pop().visible = false;
                                 }
                                 addr141:
                              }
                              §§goto(addr69);
                           }
                           else
                           {
                              this.costGroup.includeInLayout = false;
                              if(!_loc2_)
                              {
                                 this.costGroup.visible = false;
                                 if(!_loc2_)
                                 {
                                    §§goto(addr69);
                                 }
                                 addr114:
                                 §§push(this.infoIcon);
                                 if(_loc1_ || Boolean(this))
                                 {
                                    §§push(true);
                                    if(_loc1_)
                                    {
                                       addr126:
                                       §§pop().visible = §§pop();
                                       if(!(_loc2_ && _loc1_))
                                       {
                                          §§goto(addr141);
                                       }
                                    }
                                 }
                                 else
                                 {
                                    addr146:
                                    §§push(false);
                                    if(_loc1_)
                                    {
                                       §§pop().includeInLayout = §§pop();
                                       if(_loc1_ || Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr69);
                              }
                           }
                           addr99:
                           §§push(this.infoIcon);
                           if(!(_loc2_ && _loc2_))
                           {
                              §§push(true);
                              if(!_loc2_)
                              {
                                 §§pop().includeInLayout = §§pop();
                                 if(!_loc2_)
                                 {
                                    §§goto(addr114);
                                 }
                              }
                              §§goto(addr126);
                           }
                           §§goto(addr146);
                        }
                        addr91:
                        if(§§pop())
                        {
                           if(_loc1_ || _loc2_)
                           {
                              §§goto(addr99);
                           }
                           §§goto(addr141);
                        }
                        else
                        {
                           §§push(this.infoIcon);
                           if(_loc1_)
                           {
                              §§goto(addr146);
                           }
                        }
                        §§goto(addr69);
                     }
                     §§goto(addr91);
                     §§push(§§pop().showInfoIcon);
                  }
               }
            }
            §§goto(addr69);
            §§push(this.infoIcon);
         }
      }
      
      private function _GridItemNormalSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._GridItemNormalSkin_Group2_i(),this._GridItemNormalSkin_BriskImageDynaLib3_i(),this._GridItemNormalSkin_BriskImageDynaLib4_i(),this._GridItemNormalSkin_BriskImageDynaLib5_i(),this._GridItemNormalSkin_BriskMCDynaLib1_c()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr82);
               }
               §§goto(addr79);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               addr79:
               _loc1_.document = this;
               §§goto(addr82);
            }
         }
         addr82:
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.bottom = 2;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._GridItemNormalSkin_BriskImageDynaLib1_c(),this._GridItemNormalSkin_BriskImageDynaLib2_i(),this._GridItemNormalSkin_LocaLabel1_i()];
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr84:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr94:
                  BindingManager.executeBindings(this,"costGroup",this.costGroup);
               }
               addr89:
               this.costGroup = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr94);
               }
            }
            return _loc1_;
         }
         _loc1_.id = "costGroup";
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr84);
               }
            }
            §§goto(addr89);
         }
         §§goto(addr84);
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr56);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || Boolean(this))
         {
            addr56:
            _loc1_.dynaBmpSourceName = "architect_postit_price";
            if(_loc2_)
            {
               addr61:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr61);
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.bottom = 6;
               if(_loc2_)
               {
                  _loc1_.left = 14;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "priceIcon";
                     if(_loc2_ || Boolean(this))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr104);
               }
               §§goto(addr88);
            }
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr88:
               this.priceIcon = _loc1_;
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"priceIcon",this.priceIcon);
         addr104:
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "priceLabel";
            if(!_loc2_)
            {
               _loc1_.bottom = 9;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.right = 15;
                  if(!_loc2_)
                  {
                     _loc1_.text = "00.000.000";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               addr89:
               BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
            }
            §§goto(addr95);
         }
         _loc1_.id = "itemLabel";
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr84:
            this.itemLabel = _loc1_;
            if(_loc3_)
            {
               §§goto(addr89);
            }
            addr95:
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_storagePopup";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.top = 6;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr100);
               }
            }
            _loc1_.id = "backgroundPrint";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr100);
                  }
               }
               this.backgroundPrint = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr100);
            }
         }
         BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
         addr100:
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalCenter = -12;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr99:
                  BindingManager.executeBindings(this,"image",this.image);
                  §§goto(addr105);
               }
            }
         }
         _loc1_.id = "image";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  addr105:
                  return _loc1_;
               }
               §§goto(addr99);
            }
         }
         this.image = _loc1_;
         if(_loc3_ || Boolean(this))
         {
         }
         §§goto(addr99);
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
            }
            addr46:
            _loc1_.dynaBmpSourceName = "architect_icon_detailinfo";
            if(!_loc3_)
            {
               _loc1_.id = "infoIcon";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr73);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr73);
            }
            §§goto(addr78);
         }
         _loc1_.bottom = 40;
         if(!_loc3_)
         {
            _loc1_.right = 10;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr46);
            }
            addr73:
            _loc1_.document = this;
            if(_loc2_)
            {
               addr78:
               this.infoIcon = _loc1_;
               if(!(_loc3_ && _loc2_))
               {
                  addr88:
                  BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
               }
            }
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _GridItemNormalSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.top = 0;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr64:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr69:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.dynaMCSourceName = "stickytape_top";
            if(_loc3_ || _loc3_)
            {
               §§goto(addr64);
            }
            §§goto(addr69);
         }
         return _loc1_;
      }
      
      private function _GridItemNormalSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.top = 0;
               if(_loc3_)
               {
               }
               addr88:
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr103);
            }
            addr98:
            this.newIcon = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr103);
         }
         _loc1_.right = 0;
         if(!_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc2_)
            {
               _loc1_.visible = false;
               if(_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "new_icon";
                  if(_loc2_)
                  {
                     _loc1_.id = "newIcon";
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               addr103:
               BindingManager.executeBindings(this,"newIcon",this.newIcon);
               return _loc1_;
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr98);
         }
         §§goto(addr88);
      }
      
      public function ___GridItemNormalSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1299216927backgroundPrint = param1;
                  if(!_loc4_)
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get costGroup() : Group
      {
         return this._292147534costGroup;
      }
      
      public function set costGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._292147534costGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._292147534costGroup = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costGroup",_loc2_,param1));
               }
            }
         }
         addr63:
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._100313435image = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoIcon() : BriskImageDynaLib
      {
         return this._177606215infoIcon;
      }
      
      public function set infoIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._177606215infoIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._177606215infoIcon = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
            }
         }
         addr67:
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._2135689121itemLabel = param1;
                  if(_loc4_)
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
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get newIcon() : BriskImageDynaLib
      {
         return this._1844873785newIcon;
      }
      
      public function set newIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1844873785newIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1844873785newIcon = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newIcon",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     §§goto(addr54);
                  }
               }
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2126080670priceIcon;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2126080670priceIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceIcon",_loc2_,param1));
         addr68:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr67:
      }
   }
}

