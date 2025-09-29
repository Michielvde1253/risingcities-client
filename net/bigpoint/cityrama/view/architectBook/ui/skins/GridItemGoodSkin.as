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
   
   public class GridItemGoodSkin extends SparkSkin implements IStateClient2
   {
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _292147534costGroup:Group;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:GridItemComponent;
      
      public function GridItemGoodSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.width = 120;
                  if(!_loc1_)
                  {
                     this.height = 150;
                     if(_loc2_ || _loc2_)
                     {
                        this.mxmlContent = [this._GridItemGoodSkin_Group1_c()];
                        if(_loc1_ && Boolean(this))
                        {
                        }
                     }
                  }
                  addr78:
                  this.addEventListener("creationComplete",this.___GridItemGoodSkin_SparkSkin1_creationComplete);
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               this.currentState = "up";
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr78);
               }
            }
            §§goto(addr145);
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
         addr145:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     return;
                  }
               }
            }
            §§goto(addr53);
         }
         this.__moduleFactoryInitialized = true;
         addr53:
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
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            TweenMax.to(this.infoIcon,0,{"glowFilter":{
               "color":2204858,
               "alpha":1,
               "blurX":2,
               "blurY":2,
               "strength":20
            }});
            if(_loc3_ || Boolean(param1))
            {
               §§push(this.hostComponent);
               if(!(_loc2_ && Boolean(param1)))
               {
                  addr137:
                  §§push(§§pop().itemIndex);
                  if(!_loc2_)
                  {
                     §§push(1);
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr151);
                     }
                     addr86:
                     §§push(§§pop() % §§pop());
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(0);
                        if(!_loc2_)
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc3_)
                              {
                                 §§push(this.backgroundPrint);
                                 if(_loc3_ || _loc2_)
                                 {
                                    §§push("ressource_cardboard3_small");
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(_loc3_ || Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    addr149:
                                    §§push("ressource_cardboard2_small");
                                 }
                                 §§pop().dynaBmpSourceName = §§pop();
                              }
                           }
                           else
                           {
                              §§goto(addr135);
                              §§push(this.hostComponent);
                           }
                           §§goto(addr151);
                        }
                        §§goto(addr139);
                     }
                     addr138:
                     addr139:
                     if(§§pop() == §§pop())
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     addr151:
                     if(§§pop() > §§pop())
                     {
                        if(!_loc2_)
                        {
                           §§push(this.hostComponent);
                           if(_loc2_)
                           {
                           }
                           addr135:
                           §§push(§§pop().itemIndex);
                        }
                     }
                     return;
                     §§push(0);
                  }
                  §§goto(addr138);
                  §§push(§§pop() % 2);
               }
               §§push(§§pop().itemIndex);
               if(_loc3_ || Boolean(this))
               {
                  §§push(3);
                  if(!_loc2_)
                  {
                     §§goto(addr86);
                  }
               }
               §§goto(addr137);
            }
            §§goto(addr149);
            §§push(this.backgroundPrint);
         }
         §§goto(addr151);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.commitProperties();
            if(!_loc2_)
            {
               if(this.costGroup)
               {
                  if(!_loc2_)
                  {
                     §§push(this.hostComponent);
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(§§pop().showPrice);
                        if(!(_loc2_ && _loc2_))
                        {
                           if(§§pop())
                           {
                              if(!(_loc2_ && _loc1_))
                              {
                                 this.costGroup.includeInLayout = true;
                                 if(!_loc2_)
                                 {
                                    this.costGroup.visible = true;
                                    if(_loc2_)
                                    {
                                    }
                                    addr91:
                                    §§push(this.infoIcon);
                                    if(_loc1_ || _loc1_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc1_)
                                          {
                                             §§push(this.hostComponent);
                                          }
                                       }
                                    }
                                    §§push(true);
                                    if(_loc1_)
                                    {
                                       §§pop().visible = §§pop();
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    else
                                    {
                                       addr159:
                                       §§pop().includeInLayout = §§pop();
                                       if(_loc1_)
                                       {
                                       }
                                    }
                                 }
                              }
                           }
                           else
                           {
                              this.costGroup.includeInLayout = false;
                              if(!(_loc2_ && _loc2_))
                              {
                                 this.costGroup.visible = false;
                                 if(!_loc2_)
                                 {
                                    §§goto(addr91);
                                 }
                              }
                           }
                        }
                        addr106:
                        if(§§pop())
                        {
                           if(!(_loc2_ && _loc2_))
                           {
                              §§push(this.infoIcon);
                              if(_loc1_ || _loc2_)
                              {
                                 §§push(true);
                                 if(!_loc2_)
                                 {
                                    §§pop().includeInLayout = §§pop();
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 §§goto(addr159);
                              }
                              else
                              {
                                 addr156:
                                 §§push(false);
                                 if(_loc1_)
                                 {
                                    §§goto(addr159);
                                 }
                              }
                              addr165:
                              §§pop().visible = §§pop();
                           }
                        }
                        else
                        {
                           §§push(this.infoIcon);
                           if(!_loc2_)
                           {
                              §§goto(addr156);
                           }
                        }
                        §§goto(addr165);
                        §§push(false);
                     }
                     §§goto(addr106);
                     §§push(§§pop().showInfoIcon);
                  }
               }
               return;
            }
            §§push(this.infoIcon);
            if(_loc1_ || _loc1_)
            {
               §§goto(addr91);
            }
         }
         §§goto(addr106);
         §§push(this.infoIcon);
      }
      
      private function _GridItemGoodSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            §§goto(addr76);
         }
         _loc1_.mxmlContent = [this._GridItemGoodSkin_Group2_i(),this._GridItemGoodSkin_BriskImageDynaLib3_i(),this._GridItemGoodSkin_BriskImageDynaLib4_i(),this._GridItemGoodSkin_BriskImageDynaLib5_i(),this._GridItemGoodSkin_BriskMCDynaLib1_c()];
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _GridItemGoodSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.bottom = 2;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._GridItemGoodSkin_BriskImageDynaLib1_c(),this._GridItemGoodSkin_BriskImageDynaLib2_c(),this._GridItemGoodSkin_LocaLabel1_i()];
               if(_loc2_ || _loc3_)
               {
               }
               addr84:
               this.costGroup = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr95);
            }
            §§goto(addr89);
         }
         _loc1_.id = "costGroup";
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr89:
                  BindingManager.executeBindings(this,"costGroup",this.costGroup);
                  addr95:
                  return _loc1_;
               }
            }
         }
         §§goto(addr84);
      }
      
      private function _GridItemGoodSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
            }
            addr76:
            _loc1_.document = this;
            §§goto(addr79);
         }
         _loc1_.dynaBmpSourceName = "architect_postit_price";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _GridItemGoodSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc2_)
            {
               _loc1_.bottom = 6;
               if(_loc3_)
               {
               }
            }
            §§goto(addr59);
         }
         _loc1_.left = 14;
         if(!_loc2_)
         {
            addr59:
            _loc1_.dynaBmpSourceName = "cc_icon_small";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr72);
            }
            _loc1_.document = this;
            §§goto(addr72);
         }
         addr72:
         return _loc1_;
      }
      
      private function _GridItemGoodSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "priceLabel";
            if(!_loc2_)
            {
               _loc1_.bottom = 9;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.right = 15;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr72:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr94:
                  this.itemLabel = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr94);
               }
            }
            _loc1_.text = "00.000.000";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "itemLabel";
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr72);
               }
            }
            §§goto(addr72);
         }
         return _loc1_;
      }
      
      private function _GridItemGoodSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_storagePopup";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr61);
            }
            _loc1_.top = 6;
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ressource_cardboard1_small";
               if(_loc2_)
               {
                  addr61:
                  _loc1_.id = "backgroundPrint";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr78);
               }
               §§goto(addr93);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr78:
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
                  addr88:
                  this.backgroundPrint = _loc1_;
                  if(!_loc3_)
                  {
                     addr93:
                     BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
                  }
               }
               return _loc1_;
            }
            §§goto(addr93);
         }
         §§goto(addr88);
      }
      
      private function _GridItemGoodSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.verticalCenter = -12;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ && Boolean(this))
               {
               }
               addr58:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  §§goto(addr63);
               }
            }
            _loc1_.id = "image";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr58);
                  }
               }
            }
            §§goto(addr63);
         }
         BindingManager.executeBindings(this,"image",this.image);
         addr63:
         this.image = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _GridItemGoodSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.bottom = 43;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.right = 15;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.dynaBmpSourceName = "architect_icon_detailinfo";
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.id = "infoIcon";
                        if(!_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                              §§goto(addr105);
                           }
                        }
                     }
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr89:
               this.infoIcon = _loc1_;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr105);
            }
         }
         BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
         addr105:
         return _loc1_;
      }
      
      private function _GridItemGoodSkin_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.top = 0;
               if(_loc3_)
               {
               }
               §§goto(addr67);
            }
            addr64:
            _loc1_.document = this;
            §§goto(addr67);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_)
         {
            _loc1_.dynaMCSourceName = "stickytape_top";
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               addr67:
               return _loc1_;
            }
         }
         §§goto(addr64);
      }
      
      public function ___GridItemGoodSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1299216927backgroundPrint;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1299216927backgroundPrint = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr60);
            }
         }
         addr68:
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
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this._292147534costGroup = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costGroup",_loc2_,param1));
         addr72:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._100313435image = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
         addr77:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._177606215infoIcon = param1;
                  if(_loc3_)
                  {
                  }
                  addr43:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr43);
                  }
               }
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2135689121itemLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
         addr63:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._213507019hostComponent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

