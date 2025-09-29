package net.bigpoint.cityrama.view.storageBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.storage.vo.StorageObjectVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class StorageItemRenderer extends ItemRenderer implements IStateClient2
   {
      public static var REBUY_GOOD:String = "REBUY_GOOD";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         REBUY_GOOD = "REBUY_GOOD";
      }
      
      private var _1299216927backgroundPrint:BriskImageDynaLib;
      
      private var _1788023724emptySlotGroup:HGroup;
      
      private var _100313435image:BriskImageDynaLib;
      
      private var _361121306improBadge:BriskImageDynaLib;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var _1849499341plusIcon:BriskImageDynaLib;
      
      private var _525604071storageSlot:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:StorageObjectVo;
      
      private var _isDirty:Boolean;
      
      public function StorageItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.autoDrawBackground = false;
                  if(_loc1_ || _loc2_)
                  {
                     this.width = 120;
                     if(_loc1_)
                     {
                        this.height = 150;
                        if(_loc1_ || _loc2_)
                        {
                           this.mxmlContent = [this._StorageItemRenderer_Group1_i(),this._StorageItemRenderer_HGroup2_i()];
                           if(_loc2_)
                           {
                           }
                        }
                        this.currentState = "normal";
                        if(!(_loc2_ && _loc1_))
                        {
                           this.addEventListener("rollOver",this.___StorageItemRenderer_ItemRenderer1_rollOver);
                           if(_loc1_)
                           {
                           }
                        }
                     }
                  }
                  addr112:
                  states = [new State({
                     "name":"normal",
                     "overrides":[]
                  }),new State({
                     "name":"disabled",
                     "overrides":[]
                  })];
               }
               this.addEventListener("rollOut",this.___StorageItemRenderer_ItemRenderer1_rollOut);
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr112);
            }
            this.addEventListener("click",this.___StorageItemRenderer_ItemRenderer1_click);
            if(!_loc2_)
            {
               §§goto(addr112);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      override public function get data() : Object
      {
         return super.data;
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(!RandomUtilities.isEqual(super.data,param1))
            {
               if(!(_loc2_ && _loc2_))
               {
                  super.data = param1;
                  if(_loc3_)
                  {
                     this._data = param1 as StorageObjectVo;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this._isDirty = true;
               if(_loc3_)
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.commitProperties();
            if(_loc3_ || _loc2_)
            {
               §§push(this._data);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§pop();
                           if(!_loc2_)
                           {
                              §§push(this._isDirty);
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§push(§§pop());
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                                 addr91:
                                 if(!§§pop())
                                 {
                                    if(_loc3_ || _loc3_)
                                    {
                                       var _loc1_:*;
                                       this.plusIcon.includeInLayout = _loc1_ = this._data.showPlus();
                                       this.plusIcon.visible = _loc1_;
                                       if(_loc2_)
                                       {
                                       }
                                       addr124:
                                       §§push(this.image);
                                       if(!_loc2_)
                                       {
                                          §§push(this._data);
                                          if(_loc3_ || Boolean(this))
                                          {
                                             §§pop().alpha = §§pop().imageAlpha;
                                             if(_loc3_ || Boolean(this))
                                             {
                                                addr283:
                                                addr284:
                                                §§push(this.image);
                                                if(_loc3_)
                                                {
                                                   §§push(this._data);
                                                }
                                                §§pop().mouseChildren = false;
                                                if(!(_loc2_ && _loc2_))
                                                {
                                                   addr292:
                                                   this.storageSlot.includeInLayout = this.storageSlot.visible = true;
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      addr310:
                                                      this.emptySlotGroup.includeInLayout = this.emptySlotGroup.visible = false;
                                                      if(!(_loc3_ || _loc2_))
                                                      {
                                                         addr354:
                                                         this.emptySlotGroup.includeInLayout = this.emptySlotGroup.visible = true;
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                          §§pop().briskDynaVo = §§pop().imageData;
                                          if(_loc3_)
                                          {
                                             this.backgroundPrint.briskDynaVo = this._data.getBackgroundPrintByIndex(itemIndex);
                                             if(_loc3_)
                                             {
                                                addr167:
                                                §§push(this._data.showBadge());
                                             }
                                          }
                                          §§goto(addr310);
                                       }
                                       §§push(false);
                                       if(_loc3_)
                                       {
                                          §§pop().mouseEnabled = §§pop();
                                          if(_loc3_)
                                          {
                                             §§goto(addr283);
                                             §§push(this.image);
                                          }
                                          §§goto(addr354);
                                       }
                                       §§goto(addr284);
                                    }
                                 }
                                 else
                                 {
                                    this.storageSlot.visible = _loc1_ = false;
                                    this.storageSlot.includeInLayout = _loc1_;
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       §§goto(addr354);
                                    }
                                 }
                              }
                              addr168:
                              if(§§pop())
                              {
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§push(this.improBadge);
                                    if(!(_loc2_ && _loc3_))
                                    {
                                       §§pop().briskDynaVo = this._data.badgeData();
                                       if(_loc3_ || Boolean(this))
                                       {
                                          addr252:
                                          §§push(this.improBadge);
                                          if(!_loc2_)
                                          {
                                             §§push(this.improBadge);
                                             if(_loc3_ || _loc1_)
                                             {
                                                §§push(true);
                                                if(!_loc2_)
                                                {
                                                   addr255:
                                                   §§push(§§pop());
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      _loc1_ = §§pop();
                                                      if(!_loc2_)
                                                      {
                                                         §§pop().visible = §§pop();
                                                         if(!_loc2_)
                                                         {
                                                            §§push(_loc1_);
                                                            if(!_loc2_)
                                                            {
                                                               if(!_loc2_)
                                                               {
                                                                  §§pop().includeInLayout = §§pop();
                                                                  if(_loc2_ && _loc1_)
                                                                  {
                                                                  }
                                                                  §§goto(addr292);
                                                               }
                                                               §§goto(addr283);
                                                            }
                                                            addr258:
                                                            §§pop().includeInLayout = §§pop();
                                                            if(_loc3_ || _loc2_)
                                                            {
                                                            }
                                                            §§goto(addr283);
                                                         }
                                                         addr257:
                                                         §§goto(addr258);
                                                      }
                                                      addr256:
                                                      §§goto(addr257);
                                                      §§push(_loc1_);
                                                   }
                                                   §§pop().visible = §§pop();
                                                   §§goto(addr256);
                                                }
                                                addr254:
                                                _loc1_ = §§pop();
                                                §§goto(addr255);
                                             }
                                             addr253:
                                             §§goto(addr254);
                                             §§push(§§pop());
                                          }
                                          §§goto(addr253);
                                          §§push(false);
                                       }
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(this.improBadge);
                              }
                              §§goto(addr252);
                              §§push(this.improBadge);
                           }
                           this.itemLabel.text = LocaUtils.getThousendSeperatedNumber(this._data.currentStock);
                           if(!_loc2_)
                           {
                              §§goto(addr124);
                           }
                           §§goto(addr252);
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc3_ || _loc1_)
                     {
                        this._isDirty = false;
                        if(_loc3_ || _loc1_)
                        {
                           §§push(this._data);
                           if(_loc3_)
                           {
                           }
                           §§goto(addr167);
                        }
                        §§goto(addr354);
                     }
                     §§goto(addr124);
                  }
               }
               §§push(§§pop().showEmptySlot());
               if(_loc3_ || _loc1_)
               {
                  §§goto(addr91);
               }
               §§goto(addr168);
            }
            return;
         }
         §§push(this.image);
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr124);
         }
         §§goto(addr283);
      }
      
      private function mouseOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            §§push(this._data);
            if(!_loc3_)
            {
               addr65:
               §§push(§§pop().showEmptySlot());
               if(_loc2_)
               {
                  if(!§§pop())
                  {
                     if(_loc2_)
                     {
                        dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,this._data.goodObjectVo != null ? UIInfolayerDispatcherEvent.CALLER_TYPE_GOOD : UIInfolayerDispatcherEvent.CALLER_TYPE_IMPROVEMENT,this._data.configId,true,false));
                        if(_loc2_)
                        {
                        }
                     }
                     addr98:
                     this.plusIcon.scaleY += 0.05;
                     addr102:
                     return;
                     addr94:
                     addr96:
                  }
                  §§push(this._data);
               }
               if(§§pop())
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
                  §§goto(addr94);
               }
               §§goto(addr102);
            }
            §§goto(addr65);
            §§push(§§pop().showPlus());
         }
         §§push(this.plusIcon);
         if(_loc2_)
         {
            §§push(this.plusIcon);
            if(_loc2_)
            {
               §§pop().scaleX = §§pop().scaleX + 0.05;
               if(_loc3_)
               {
               }
               §§goto(addr102);
            }
            §§goto(addr98);
         }
         §§goto(addr96);
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            §§push(this._data);
            if(!_loc3_)
            {
               §§goto(addr82);
            }
            addr82:
            §§push(§§pop().showEmptySlot());
            if(!_loc3_)
            {
               if(!§§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER,this._data.goodObjectVo != null ? UIInfolayerDispatcherEvent.CALLER_TYPE_GOOD : UIInfolayerDispatcherEvent.CALLER_TYPE_IMPROVEMENT,this._data.configId,true,false));
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr104);
                  }
               }
               §§push(this._data);
            }
            if(§§pop())
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(this.plusIcon);
                  if(_loc2_)
                  {
                     §§push(1);
                     if(_loc2_)
                     {
                        §§pop().scaleX = §§pop();
                        if(_loc3_)
                        {
                        }
                     }
                     addr103:
                     §§pop().scaleY = §§pop();
                  }
                  addr102:
                  §§goto(addr103);
                  §§push(1);
               }
            }
            addr104:
            return;
            §§push(§§pop().showPlus());
         }
         §§goto(addr102);
         §§push(this.plusIcon);
      }
      
      private function onClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._data.showPlus())
            {
               if(!_loc3_)
               {
                  dispatchEvent(new Event(REBUY_GOOD,true));
               }
            }
         }
      }
      
      private function _StorageItemRenderer_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._StorageItemRenderer_BriskImageDynaLib1_c(),this._StorageItemRenderer_BriskImageDynaLib2_i(),this._StorageItemRenderer_BriskImageDynaLib3_i(),this._StorageItemRenderer_HGroup1_c(),this._StorageItemRenderer_BriskMCDynaLib1_c(),this._StorageItemRenderer_BriskImageDynaLib5_i(),this._StorageItemRenderer_BriskImageDynaLib6_i()];
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr78:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr83:
                     this.storageSlot = _loc1_;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr99);
               }
               _loc1_.id = "storageSlot";
               if(_loc3_)
               {
               }
               addr99:
               return _loc1_;
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr78);
            }
            §§goto(addr83);
         }
         BindingManager.executeBindings(this,"storageSlot",this.storageSlot);
         §§goto(addr78);
      }
      
      private function _StorageItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.bottom = 2;
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr77);
               }
            }
            addr74:
            _loc1_.document = this;
            §§goto(addr77);
         }
         _loc1_.dynaBmpSourceName = "architect_postit_price";
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            addr77:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _StorageItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_storagePopup";
            if(_loc2_ && _loc3_)
            {
            }
            addr89:
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(this)))
            {
               addr99:
               this.backgroundPrint = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"backgroundPrint",this.backgroundPrint);
               }
            }
            §§goto(addr110);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.top = 6;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "ressource_cardboard1_small";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "backgroundPrint";
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               addr110:
               return _loc1_;
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr89);
            }
         }
         §§goto(addr99);
      }
      
      private function _StorageItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = -12;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr88);
               }
               addr83:
               this.image = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr88);
            }
            _loc1_.id = "image";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr88);
               }
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr83);
         }
         addr88:
         BindingManager.executeBindings(this,"image",this.image);
         return _loc1_;
      }
      
      private function _StorageItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.bottom = 7;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.left = 16;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.right = 16;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr86);
                  }
               }
               §§goto(addr78);
            }
         }
         _loc1_.mxmlContent = [this._StorageItemRenderer_BriskImageDynaLib4_c(),this._StorageItemRenderer_LocaLabel1_i()];
         if(_loc3_)
         {
            addr78:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr83:
                  _loc1_.document = this;
               }
            }
            addr86:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _StorageItemRenderer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_storagePopup";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr53);
         }
         _loc1_.dynaBmpSourceName = "icon_product";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr53:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr58:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _StorageItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "priceLabel";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc2_)
               {
               }
               addr74:
               BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
            }
            §§goto(addr80);
         }
         _loc1_.id = "itemLabel";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr80);
            }
         }
         this.itemLabel = _loc1_;
         if(_loc3_)
         {
            §§goto(addr74);
         }
         addr80:
         return _loc1_;
      }
      
      private function _StorageItemRenderer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.top = 0;
               if(_loc2_)
               {
               }
               §§goto(addr81);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr81);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr81);
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _StorageItemRenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_mainbar_icon_add";
               if(!_loc2_)
               {
                  _loc1_.top = 7;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr114:
                  BindingManager.executeBindings(this,"plusIcon",this.plusIcon);
                  §§goto(addr120);
               }
               addr77:
               _loc1_.id = "plusIcon";
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     addr120:
                     return _loc1_;
                  }
               }
               addr104:
               this.plusIcon = _loc1_;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr114);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr104);
            }
            §§goto(addr114);
         }
         _loc1_.right = 1;
         if(_loc3_ || _loc2_)
         {
            _loc1_.visible = false;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr77);
         }
         _loc1_.includeInLayout = false;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr77);
         }
         §§goto(addr114);
      }
      
      private function _StorageItemRenderer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "hip_badge_common_small";
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr109);
            }
         }
         _loc1_.top = 6;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.left = 3;
            if(!_loc2_)
            {
               _loc1_.visible = false;
               if(!_loc2_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc3_)
                  {
                     _loc1_.id = "improBadge";
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr92);
               }
               §§goto(addr119);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr92:
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr109);
         }
         addr109:
         this.improBadge = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr119:
            BindingManager.executeBindings(this,"improBadge",this.improBadge);
         }
         return _loc1_;
      }
      
      private function _StorageItemRenderer_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.top = 6;
                  if(_loc3_)
                  {
                  }
                  addr98:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        addr110:
                        _loc1_.document = this;
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
                  this.emptySlotGroup = _loc1_;
                  if(_loc2_)
                  {
                     BindingManager.executeBindings(this,"emptySlotGroup",this.emptySlotGroup);
                  }
               }
               §§goto(addr131);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || _loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc2_ || _loc2_)
            {
               _loc1_.visible = false;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr110);
            }
            _loc1_.mxmlContent = [this._StorageItemRenderer_BriskImageDynaLib7_c()];
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.id = "emptySlotGroup";
               if(_loc3_)
               {
               }
            }
            addr131:
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _StorageItemRenderer_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_storagePopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "emptySlot_bg";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      public function ___StorageItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.mouseOverHandler(param1);
         }
      }
      
      public function ___StorageItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.mouseOutHandler(param1);
         }
      }
      
      public function ___StorageItemRenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.onClicked(param1);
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1299216927backgroundPrint = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundPrint",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get emptySlotGroup() : HGroup
      {
         return this._1788023724emptySlotGroup;
      }
      
      public function set emptySlotGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1788023724emptySlotGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1788023724emptySlotGroup = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emptySlotGroup",_loc2_,param1));
            }
         }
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._100313435image = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"image",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get improBadge() : BriskImageDynaLib
      {
         return this._361121306improBadge;
      }
      
      public function set improBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._361121306improBadge;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improBadge",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._361121306improBadge = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._2135689121itemLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get plusIcon() : BriskImageDynaLib
      {
         return this._1849499341plusIcon;
      }
      
      public function set plusIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1849499341plusIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusIcon",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._1849499341plusIcon = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr62:
            return;
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get storageSlot() : Group
      {
         return this._525604071storageSlot;
      }
      
      public function set storageSlot(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._525604071storageSlot;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._525604071storageSlot = param1;
                  if(_loc3_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"storageSlot",_loc2_,param1));
         addr63:
      }
   }
}

