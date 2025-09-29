package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class DepartmentListItemRenderer extends ItemRenderer
   {
      private var _93494179badge:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isDirty:Boolean;
      
      private var _department:String;
      
      public function DepartmentListItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr67);
         }
         mx_internal::_document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            this.width = 30;
            if(_loc1_)
            {
            }
            §§goto(addr67);
         }
         this.mxmlContent = [this._DepartmentListItemRenderer_HGroup1_c()];
         addr67:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr61);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr61:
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
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.data = param1;
            if(!(_loc2_ && _loc3_))
            {
               §§push(param1 is String);
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     addr83:
                     if(_loc3_)
                     {
                        §§push(RandomUtilities.isEqual(param1,this._department));
                     }
                     invalidateProperties();
                  }
                  §§goto(addr85);
               }
               if(!§§pop())
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr85);
            }
            §§goto(addr71);
         }
         this._isDirty = true;
         if(!_loc2_)
         {
            addr71:
            this._department = param1 as String;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr83);
            }
            addr85:
            return;
         }
         §§goto(addr83);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(!_loc1_)
            {
               addr179:
               §§push(this._department);
               if(_loc2_)
               {
                  §§push(§§pop());
                  if(!_loc1_)
                  {
                     addr49:
                     if(§§pop())
                     {
                        if(!_loc1_)
                        {
                           §§pop();
                           if(!(_loc1_ && _loc1_))
                           {
                              §§push(this._isDirty);
                              if(_loc2_ || _loc1_)
                              {
                              }
                           }
                           addr152:
                           §§push(this.badge);
                           if(_loc2_ || _loc1_)
                           {
                              addr168:
                              §§push("badge_police");
                              if(!_loc1_)
                              {
                                 addr171:
                                 §§pop().dynaBmpSourceName = §§pop();
                                 §§goto(addr186);
                              }
                              §§goto(addr185);
                           }
                           addr185:
                           §§pop().dynaBmpSourceName = §§pop();
                           addr186:
                           if(!_loc2_)
                           {
                              addr182:
                              §§push(this.badge);
                           }
                           return;
                           §§push("badge_hospital");
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           this._isDirty = false;
                           if(_loc2_ || _loc1_)
                           {
                           }
                        }
                     }
                     §§goto(addr186);
                  }
                  §§goto(addr49);
                  §§push(§§pop());
               }
               if(§§pop() == ServerTagConstants.HOSPITAL)
               {
                  if(!_loc1_)
                  {
                     §§goto(addr182);
                  }
               }
               §§goto(addr186);
            }
            addr110:
            §§push(this.badge);
            if(_loc2_ || _loc1_)
            {
               §§push("badge_fire");
               if(!(_loc1_ && _loc1_))
               {
                  §§pop().dynaBmpSourceName = §§pop();
                  if(_loc1_ && _loc1_)
                  {
                  }
                  §§goto(addr186);
               }
               else
               {
                  §§goto(addr171);
               }
            }
            else
            {
               §§goto(addr168);
            }
            §§goto(addr168);
         }
         §§push(this.badge);
         if(_loc2_ || Boolean(this))
         {
            §§push("gui_infield_gui_infolayer");
            if(_loc2_ || Boolean(this))
            {
               §§pop().dynaLibName = §§pop();
               if(_loc2_ || _loc2_)
               {
                  §§push(this._department);
                  if(_loc2_ || _loc1_)
                  {
                     §§push(ServerTagConstants.FIRE_DEPARTMENT);
                     if(!_loc1_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(!_loc1_)
                           {
                              §§goto(addr110);
                           }
                        }
                        else
                        {
                           §§push(this._department);
                           if(_loc2_)
                           {
                              §§push(ServerTagConstants.POLICE_DEPARTMENT);
                              if(_loc2_ || _loc1_)
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    if(_loc2_)
                                    {
                                       §§goto(addr152);
                                    }
                                 }
                                 else
                                 {
                                    §§push(this._department);
                                 }
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr179);
               }
            }
            §§goto(addr171);
         }
         §§goto(addr152);
      }
      
      private function _DepartmentListItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = null;
         _loc1_ = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr79);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
            _loc1_.width = 30;
            if(_loc3_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._DepartmentListItemRenderer_BriskImageDynaLib1_i()];
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr79);
               }
            }
            §§goto(addr84);
         }
         addr79:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr84:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _DepartmentListItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "batch_mini_fire";
               if(!_loc2_)
               {
                  _loc1_.id = "badge";
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                     addr74:
                     this.badge = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr74);
               }
            }
            BindingManager.executeBindings(this,"badge",this.badge);
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get badge() : BriskImageDynaLib
      {
         return this._93494179badge;
      }
      
      public function set badge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._93494179badge;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         this._93494179badge = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badge",_loc2_,param1));
         addr51:
      }
   }
}

