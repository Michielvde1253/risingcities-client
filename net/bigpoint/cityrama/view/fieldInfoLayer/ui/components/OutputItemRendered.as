package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.detailViews.vo.SimpleItemVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class OutputItemRendered extends ItemRenderer
   {
      private var _906050231effectAmount:LocaLabel;
      
      private var _1715632060effectName:LocaLabel;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:SimpleItemVo;
      
      private var _isDirty:Boolean;
      
      public function OutputItemRendered()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
               {
               }
               §§goto(addr82);
            }
            this.autoDrawBackground = false;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr82);
         }
         this.percentWidth = 100;
         if(!(_loc2_ && Boolean(this)))
         {
            this.maxWidth = 254;
            if(_loc2_)
            {
            }
            §§goto(addr82);
         }
         this.mxmlContent = [this._OutputItemRendered_HGroup1_c()];
         addr82:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr44);
         }
         this.__moduleFactoryInitialized = true;
         addr44:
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
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._isDirty);
               if(_loc1_)
               {
                  §§push(§§pop());
                  if(_loc1_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           §§pop();
                           addr51:
                           if(_loc1_)
                           {
                              addr126:
                              §§push(this._data);
                              if(!_loc2_)
                              {
                                 §§push(§§pop());
                              }
                              §§push(§§pop().colorModifier);
                              if(!_loc2_)
                              {
                                 addr168:
                                 §§push(0);
                                 if(!_loc2_)
                                 {
                                    addr205:
                                    if(§§pop() == §§pop())
                                    {
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          addr140:
                                          §§push(this.effectAmount);
                                          if(_loc1_ || Boolean(this))
                                          {
                                             §§push("color");
                                             if(_loc1_)
                                             {
                                                §§push(5726299);
                                                if(_loc1_ || _loc2_)
                                                {
                                                   §§pop().setStyle(§§pop(),§§pop());
                                                   if(_loc2_)
                                                   {
                                                   }
                                                }
                                                else
                                                {
                                                   addr198:
                                                   §§pop().setStyle(§§pop(),§§pop());
                                                   if(!_loc2_)
                                                   {
                                                      addr201:
                                                   }
                                                }
                                             }
                                          }
                                          else
                                          {
                                             addr187:
                                             §§push("color");
                                             if(_loc1_)
                                             {
                                                §§push(8237580);
                                                if(!(_loc2_ && _loc1_))
                                                {
                                                   §§goto(addr198);
                                                }
                                             }
                                             addr206:
                                             §§pop().setStyle(§§pop(),§§pop());
                                          }
                                       }
                                       §§goto(addr207);
                                    }
                                    else
                                    {
                                       addr166:
                                       §§push(this._data.colorModifier);
                                    }
                                    §§goto(addr206);
                                    §§push(14300688);
                                 }
                                 if(§§pop() > §§pop())
                                 {
                                    if(_loc1_)
                                    {
                                       addr171:
                                       §§push(this.effectAmount);
                                       if(_loc1_ || _loc2_)
                                       {
                                          §§goto(addr187);
                                       }
                                       §§goto(addr205);
                                    }
                                    §§goto(addr201);
                                 }
                                 else
                                 {
                                    §§push(this.effectAmount);
                                 }
                                 §§goto(addr205);
                                 §§push("color");
                              }
                              §§goto(addr168);
                              §§push(0);
                           }
                           this._isDirty = false;
                           if(!(_loc2_ && _loc1_))
                           {
                              §§push(this.icon);
                              if(_loc1_)
                              {
                                 §§push(this._data);
                                 if(_loc1_)
                                 {
                                    addr80:
                                    §§push(§§pop().imageId);
                                    if(_loc1_)
                                    {
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(!_loc2_)
                                       {
                                          §§push(this.icon);
                                       }
                                    }
                                    §§pop().dynaLibName = §§pop();
                                    if(!_loc2_)
                                    {
                                       this.effectName.text = this._data.text;
                                       if(_loc1_ || Boolean(this))
                                       {
                                       }
                                       §§goto(addr201);
                                    }
                                    §§goto(addr171);
                                 }
                                 addr79:
                                 §§goto(addr80);
                                 §§push(§§pop().dynaLibName);
                              }
                              §§goto(addr79);
                              §§push(this._data);
                           }
                           §§push(this.effectAmount);
                           if(_loc1_ || _loc2_)
                           {
                              §§pop().text = LocaUtils.getThousendSeperatedNumber(Math.abs(this._data.amount));
                              if(_loc1_)
                              {
                              }
                              §§goto(addr171);
                           }
                           §§goto(addr187);
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc2_ && _loc1_))
                  {
                     §§goto(addr51);
                  }
                  §§goto(addr140);
               }
               addr207:
               return;
            }
         }
         §§push(this._data);
         if(_loc1_)
         {
            §§goto(addr126);
         }
         §§goto(addr166);
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(param1 is SimpleItemVo);
            if(_loc3_)
            {
               if(§§pop())
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr68:
                  this._isDirty = true;
                  if(!_loc2_)
                  {
                     addr73:
                     invalidateProperties();
                  }
               }
               §§goto(addr75);
            }
            §§goto(addr41);
         }
         addr41:
         if(§§pop())
         {
            if(_loc3_ || _loc3_)
            {
               this._data = param1 as SimpleItemVo;
               if(!(_loc2_ && Boolean(param1)))
               {
                  §§goto(addr68);
               }
            }
            §§goto(addr73);
         }
         addr75:
         RandomUtilities.isUnEqual(param1,this._data);
      }
      
      private function _OutputItemRendered_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "right";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                     _loc1_.gap = 3;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.height = 28;
                        if(_loc2_)
                        {
                        }
                     }
                     addr99:
                     _loc1_.document = this;
                  }
                  addr94:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr99);
                     }
                  }
               }
               _loc1_.maxHeight = 28;
               if(_loc2_)
               {
               }
               §§goto(addr99);
            }
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._OutputItemRendered_LocaLabel1_i(),this._OutputItemRendered_LocaLabel2_i(),this._OutputItemRendered_BriskImageDynaLib1_i()];
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr94);
         }
         §§goto(addr99);
      }
      
      private function _OutputItemRendered_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(!_loc2_)
               {
                  _loc1_.styleName = "residentialOutputItem";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "effectName";
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr85);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr79);
               }
            }
         }
         this.effectName = _loc1_;
         if(_loc3_)
         {
            addr79:
            BindingManager.executeBindings(this,"effectName",this.effectName);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _OutputItemRendered_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = null;
         _loc1_ = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "postitHeader";
            if(_loc3_)
            {
               _loc1_.id = "effectAmount";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr62:
                  this.effectAmount = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr62);
               }
            }
            BindingManager.executeBindings(this,"effectAmount",this.effectAmount);
         }
         return _loc1_;
      }
      
      private function _OutputItemRendered_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "icon";
               if(_loc2_)
               {
               }
               addr79:
               BindingManager.executeBindings(this,"icon",this.icon);
               §§goto(addr85);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               addr85:
               return _loc1_;
            }
            addr69:
            this.icon = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr69);
         }
         §§goto(addr79);
      }
      
      [Bindable(event="propertyChange")]
      public function get effectAmount() : LocaLabel
      {
         return this._906050231effectAmount;
      }
      
      public function set effectAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._906050231effectAmount;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._906050231effectAmount = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectAmount",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectName() : LocaLabel
      {
         return this._1715632060effectName;
      }
      
      public function set effectName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1715632060effectName;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectName",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._1715632060effectName = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr73:
            return;
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3226745icon;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._3226745icon = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
   }
}

