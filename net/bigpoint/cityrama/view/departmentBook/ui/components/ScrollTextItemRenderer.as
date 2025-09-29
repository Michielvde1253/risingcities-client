package net.bigpoint.cityrama.view.departmentBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.schoolBook.CharacteristicsEntryVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ScrollTextItemRenderer extends ItemRenderer
   {
      private var _2135689121itemLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CharacteristicsEntryVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function ScrollTextItemRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_)
            {
            }
            addr63:
            this.mxmlContent = [this._ScrollTextItemRenderer_LocaLabel1_i()];
            §§goto(addr68);
         }
         mx_internal::_document = this;
         if(!(_loc1_ && _loc1_))
         {
            this.focusEnabled = false;
            if(_loc2_ || _loc1_)
            {
            }
            addr68:
            return;
         }
         §§goto(addr63);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && _loc2_))
            {
               return;
            }
         }
         else
         {
            §§goto(addr41);
         }
         addr41:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.data = param1;
            if(_loc2_ || _loc2_)
            {
               if(!RandomUtilities.isEqual(param1,this._data))
               {
                  if(_loc2_)
                  {
                     this._data = param1 as CharacteristicsEntryVo;
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                  }
               }
               §§goto(addr71);
            }
            §§goto(addr69);
         }
         this._dataIsDirty = true;
         if(!_loc3_)
         {
            addr69:
            invalidateProperties();
            §§goto(addr71);
         }
         addr71:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = false;
         if(!(_loc2_ && _loc3_))
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._dataIsDirty);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        this._dataIsDirty = false;
                        if(_loc3_)
                        {
                        }
                     }
                     addr63:
                     §§push(LocaUtils);
                     §§push("rcl.tooltips.minilayer.traitunlock");
                     §§push("rcl.tooltips.minilayer.traitunlock.");
                     if(!_loc2_)
                     {
                        §§push(this._data);
                        if(!(_loc2_ && _loc2_))
                        {
                           addr95:
                           §§push(§§pop().gender);
                           if(_loc3_)
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc3_)
                              {
                                 §§push(§§pop() + ".");
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§push(this._data);
                                 }
                              }
                           }
                           §§push(§§pop() + §§pop());
                        }
                        §§goto(addr95);
                        §§push(§§pop().localeId);
                     }
                     §§push(§§pop().getString(§§pop(),§§pop()).indexOf("%") == -1);
                     if(_loc3_ || _loc2_)
                     {
                     }
                     addr116:
                     _loc1_ = §§pop();
                     if(!(_loc2_ && _loc2_))
                     {
                        addr124:
                        §§push(this.itemLabel);
                        §§push(LocaUtils);
                        §§push("rcl.tooltips.minilayer.traitunlock");
                        §§push("rcl.tooltips.minilayer.traitunlock.");
                        if(!_loc2_)
                        {
                           §§push(this._data);
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(§§pop().gender);
                              if(_loc3_ || _loc2_)
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop() + ".");
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       §§push(this._data);
                                       if(_loc3_ || _loc1_)
                                       {
                                       }
                                       addr216:
                                       §§pop().toolTip = §§pop().getString(§§pop(),§§pop(),[§§pop().amountSum]);
                                       addr212:
                                    }
                                    addr173:
                                    if(!_loc1_)
                                    {
                                       §§push(this._data);
                                    }
                                    §§goto(addr212);
                                 }
                              }
                              addr170:
                              §§push(§§pop() + §§pop());
                              if(_loc3_)
                              {
                                 §§goto(addr173);
                              }
                           }
                           §§goto(addr170);
                           §§push(§§pop().localeId);
                        }
                        §§push(this._data);
                        if(!(_loc2_ && _loc1_))
                        {
                           §§push(§§pop().amountSum);
                           if(!(_loc2_ && _loc3_))
                           {
                              §§push(§§pop() * 100);
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(§§pop());
                              }
                              §§goto(addr212);
                           }
                        }
                        else
                        {
                           §§goto(addr212);
                        }
                        §§goto(addr212);
                     }
                  }
               }
               §§goto(addr116);
               §§push(!§§pop());
            }
            return;
         }
         §§push(this.itemLabel);
         if(_loc3_)
         {
            §§push(LocaUtils);
            §§push("rcl.education.characteristics");
            §§push("rcl.education.characteristics.name.capital.");
            if(_loc3_)
            {
               §§push(§§pop() + this._data.localeId);
            }
            §§push(§§pop().getString(§§pop(),§§pop()));
            if(_loc3_)
            {
               §§pop().text = §§pop();
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr63);
               }
               §§goto(addr124);
            }
            §§goto(addr216);
         }
         §§goto(addr124);
      }
      
      override public function set selected(param1:Boolean) : void
      {
      }
      
      private function _ScrollTextItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.styleName = "professionalCharacteristicsLabel";
                  if(!_loc3_)
                  {
                     _loc1_.id = "itemLabel";
                     if(_loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.itemLabel = _loc1_;
               if(_loc3_)
               {
               }
            }
            BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
         }
         return _loc1_;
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
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._2135689121itemLabel = param1;
                  if(!_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
         addr67:
      }
   }
}

