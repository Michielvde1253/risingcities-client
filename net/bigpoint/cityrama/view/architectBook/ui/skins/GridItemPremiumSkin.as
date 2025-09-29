package net.bigpoint.cityrama.view.architectBook.ui.skins
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.architectBook.ui.components.GridItemComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.Group;
   import spark.skins.SparkSkin;
   
   public class GridItemPremiumSkin extends SparkSkin implements IStateClient2
   {
      private var _292147534costGroup:Group;
      
      private var _1004941354currencyIcon:BriskImageDynaLib;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var _1844873785newIcon:BriskImageDynaLib;
      
      private var _1177829717stickyTape:BriskMCDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:GridItemComponent;
      
      public function GridItemPremiumSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(_loc2_ || _loc1_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.width = 120;
                  if(_loc2_)
                  {
                     this.height = 150;
                     if(_loc1_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr73);
               }
               this.mxmlContent = [this._GridItemPremiumSkin_Group1_c()];
               if(!(_loc1_ && _loc2_))
               {
                  §§goto(addr73);
               }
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
            §§goto(addr85);
         }
         this.addEventListener("creationComplete",this.___GridItemPremiumSkin_SparkSkin1_creationComplete);
         if(!_loc1_)
         {
            addr85:
            §§goto(addr73);
         }
         addr73:
         this.currentState = "up";
         if(_loc2_)
         {
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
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
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            TweenMax.to(this.infoIcon,0,{"glowFilter":{
               "color":13475921,
               "alpha":1,
               "blurX":2,
               "blurY":2,
               "strength":20
            }});
            if(_loc3_)
            {
               TweenMax.to(this.image,0,{"glowFilter":{
                  "color":15984814,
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.commitProperties();
            if(_loc2_)
            {
               if(this.costGroup)
               {
                  if(!_loc1_)
                  {
                     §§push(this.hostComponent);
                     if(_loc2_)
                     {
                        §§push(§§pop().showPrice);
                        if(!(_loc1_ && Boolean(this)))
                        {
                           if(§§pop())
                           {
                              if(_loc2_ || Boolean(this))
                              {
                                 this.costGroup.includeInLayout = true;
                                 if(_loc2_)
                                 {
                                    this.costGroup.visible = true;
                                    if(_loc1_ && _loc1_)
                                    {
                                    }
                                 }
                                 addr280:
                                 this.newIcon.visible = false;
                                 addr277:
                              }
                              addr85:
                              §§push(this.infoIcon);
                              if(!_loc1_)
                              {
                                 if(§§pop())
                                 {
                                    if(!(_loc1_ && Boolean(this)))
                                    {
                                       §§push(this.hostComponent);
                                       if(_loc2_ || Boolean(this))
                                       {
                                          §§push(§§pop().showInfoIcon);
                                          if(_loc1_ && _loc2_)
                                          {
                                          }
                                          addr211:
                                          if(§§pop())
                                          {
                                             if(_loc2_)
                                             {
                                                addr214:
                                                §§push(this.newIcon);
                                                if(!(_loc1_ && _loc2_))
                                                {
                                                   §§push(true);
                                                   if(!_loc1_)
                                                   {
                                                      §§pop().includeInLayout = §§pop();
                                                      if(!_loc1_)
                                                      {
                                                         addr229:
                                                         §§push(this.newIcon);
                                                         if(!(_loc1_ && Boolean(this)))
                                                         {
                                                            addr238:
                                                            §§push(true);
                                                            if(!(_loc1_ && _loc1_))
                                                            {
                                                               §§pop().visible = §§pop();
                                                               if(!(_loc2_ || _loc2_))
                                                               {
                                                                  §§goto(addr277);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr274:
                                                               §§pop().includeInLayout = §§pop();
                                                               if(!_loc1_)
                                                               {
                                                                  §§goto(addr277);
                                                               }
                                                            }
                                                         }
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   addr266:
                                                   §§push(false);
                                                   if(_loc2_ || Boolean(this))
                                                   {
                                                      §§goto(addr274);
                                                   }
                                                }
                                                §§goto(addr280);
                                             }
                                          }
                                          else
                                          {
                                             §§push(this.newIcon);
                                             if(_loc2_)
                                             {
                                                §§goto(addr266);
                                             }
                                          }
                                          §§goto(addr280);
                                       }
                                    }
                                 }
                                 addr196:
                                 §§push(this.newIcon);
                                 if(!(_loc1_ && _loc2_))
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc1_)
                                       {
                                          §§push(this.hostComponent);
                                       }
                                    }
                                 }
                                 §§goto(addr238);
                              }
                              §§push(true);
                              if(_loc2_ || Boolean(this))
                              {
                                 §§pop().includeInLayout = §§pop();
                                 if(_loc2_ || _loc2_)
                                 {
                                 }
                                 addr174:
                                 §§goto(addr196);
                              }
                              else
                              {
                                 addr187:
                                 §§pop().includeInLayout = §§pop();
                                 if(_loc2_)
                                 {
                                    addr193:
                                    this.infoIcon.visible = false;
                                    if(_loc2_)
                                    {
                                       §§goto(addr196);
                                    }
                                 }
                              }
                              §§goto(addr280);
                           }
                           else
                           {
                              this.costGroup.includeInLayout = false;
                              if(_loc2_)
                              {
                                 this.costGroup.visible = false;
                                 if(!(_loc1_ && _loc1_))
                                 {
                                    §§goto(addr85);
                                 }
                                 addr117:
                                 §§push(this.infoIcon);
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§goto(addr85);
                                 }
                                 §§push(true);
                                 if(_loc2_ || _loc1_)
                                 {
                                    §§pop().visible = §§pop();
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§goto(addr174);
                                    }
                                    §§goto(addr214);
                                 }
                                 else
                                 {
                                    §§goto(addr193);
                                 }
                              }
                           }
                        }
                        if(§§pop())
                        {
                           if(!_loc1_)
                           {
                              §§goto(addr117);
                           }
                           §§goto(addr229);
                        }
                        else
                        {
                           §§push(this.infoIcon);
                           if(_loc2_ || _loc2_)
                           {
                              §§push(false);
                              if(_loc2_)
                              {
                                 §§goto(addr187);
                              }
                              §§goto(addr193);
                           }
                        }
                        §§goto(addr193);
                     }
                     §§goto(addr211);
                     §§push(§§pop().showNewIcon);
                  }
               }
            }
            §§push(this.infoIcon);
            if(!(_loc1_ && _loc1_))
            {
               §§goto(addr117);
            }
            else
            {
               §§goto(addr193);
            }
         }
      }
      
      private function _GridItemPremiumSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && Boolean(this))
               {
               }
               addr71:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
            _loc1_.document = this;
            addr79:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._GridItemPremiumSkin_Group2_i(),this._GridItemPremiumSkin_BriskImageDynaLib3_c(),this._GridItemPremiumSkin_BriskImageDynaLib4_i(),this._GridItemPremiumSkin_BriskImageDynaLib5_i(),this._GridItemPremiumSkin_BriskMCDynaLib1_i(),this._GridItemPremiumSkin_BriskImageDynaLib6_i()];
         if(_loc2_)
         {
         }
         §§goto(addr71);
      }
      
      private function _GridItemPremiumSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.bottom = 2;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._GridItemPremiumSkin_BriskImageDynaLib1_c(),this._GridItemPremiumSkin_BriskImageDynaLib2_i(),this._GridItemPremiumSkin_LocaLabel1_i()];
                  if(_loc2_)
                  {
                     _loc1_.id = "costGroup";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                           addr99:
                           BindingManager.executeBindings(this,"costGroup",this.costGroup);
                        }
                     }
                  }
               }
               §§goto(addr105);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr99);
         }
         this.costGroup = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr99);
         }
         addr105:
         return _loc1_;
      }
      
      private function _GridItemPremiumSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.dynaBmpSourceName = "architect_postit_price_slightlyLarger";
                  if(_loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _GridItemPremiumSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.bottom = 6;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.left = 8;
                  if(_loc2_)
                  {
                     _loc1_.id = "currencyIcon";
                     if(_loc2_)
                     {
                     }
                  }
                  addr63:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  BindingManager.executeBindings(this,"currencyIcon",this.currencyIcon);
               }
               §§goto(addr84);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr63);
               }
            }
         }
         this.currencyIcon = _loc1_;
         if(_loc2_)
         {
            §§goto(addr63);
         }
         addr84:
         return _loc1_;
      }
      
      private function _GridItemPremiumSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "priceLabel";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.bottom = 9;
               if(_loc3_)
               {
                  _loc1_.right = 8;
                  if(!_loc2_)
                  {
                     _loc1_.text = "00.000.000";
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
            }
            §§goto(addr67);
         }
         _loc1_.id = "itemLabel";
         if(_loc3_ || _loc2_)
         {
            addr67:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr99);
            }
            §§goto(addr89);
         }
         addr89:
         this.itemLabel = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr99:
            BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
         }
         return _loc1_;
      }
      
      private function _GridItemPremiumSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
            }
            §§goto(addr59);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_ || _loc2_)
         {
            _loc1_.top = 6;
            if(_loc3_)
            {
               addr59:
               _loc1_.dynaBmpSourceName = "architect_goldprint_small";
               if(_loc3_)
               {
                  addr64:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr69:
                        _loc1_.document = this;
                     }
                  }
               }
               return _loc1_;
            }
            §§goto(addr64);
         }
         §§goto(addr69);
      }
      
      private function _GridItemPremiumSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalCenter = -12;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.id = "image";
                  if(_loc2_)
                  {
                  }
                  addr68:
                  this.image = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr84);
               }
            }
            addr78:
            BindingManager.executeBindings(this,"image",this.image);
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               addr84:
               return _loc1_;
            }
            §§goto(addr78);
         }
         §§goto(addr68);
      }
      
      private function _GridItemPremiumSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.bottom = 43;
               if(_loc2_)
               {
               }
            }
            _loc1_.right = 15;
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "architect_icon_detailinfo";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.id = "infoIcon";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr73);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr73);
                  }
               }
            }
         }
         this.infoIcon = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
         }
         addr73:
         _loc1_.document = this;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _GridItemPremiumSkin_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.top = 0;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr93:
                  BindingManager.executeBindings(this,"stickyTape",this.stickyTape);
               }
               §§goto(addr99);
            }
            §§goto(addr66);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(_loc2_)
         {
            _loc1_.id = "stickyTape";
            if(_loc2_ || _loc3_)
            {
               §§goto(addr66);
            }
         }
         addr66:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr93);
         }
         this.stickyTape = _loc1_;
         if(_loc2_)
         {
            §§goto(addr93);
         }
         addr99:
         return _loc1_;
      }
      
      private function _GridItemPremiumSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.bottom = 110;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.right = 0;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.dynaBmpSourceName = "new_icon";
                     if(_loc2_)
                     {
                        _loc1_.id = "newIcon";
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        addr83:
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               addr93:
               this.newIcon = _loc1_;
               if(_loc2_)
               {
                  BindingManager.executeBindings(this,"newIcon",this.newIcon);
               }
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr83);
            }
         }
         §§goto(addr93);
      }
      
      public function ___GridItemPremiumSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleCreationComplete(param1);
         }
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._292147534costGroup = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get currencyIcon() : BriskImageDynaLib
      {
         return this._1004941354currencyIcon;
      }
      
      public function set currencyIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1004941354currencyIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1004941354currencyIcon = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currencyIcon",_loc2_,param1));
            }
         }
         addr50:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr55:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._100313435image = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         §§goto(addr55);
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._177606215infoIcon = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemLabel() : LocaLabel
      {
         return this._2135689121itemLabel;
      }
      
      public function set itemLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2135689121itemLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._2135689121itemLabel = param1;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr48);
         }
         §§goto(addr54);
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1844873785newIcon = param1;
                  if(_loc4_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newIcon",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get stickyTape() : BriskMCDynaLib
      {
         return this._1177829717stickyTape;
      }
      
      public function set stickyTape(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1177829717stickyTape;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1177829717stickyTape = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stickyTape",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : GridItemComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:GridItemComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
   }
}

