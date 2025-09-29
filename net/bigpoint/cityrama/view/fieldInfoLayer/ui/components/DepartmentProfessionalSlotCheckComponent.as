package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.DepartmentProfessionalComponentVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class DepartmentProfessionalSlotCheckComponent extends Group
   {
      private var _3141bg:BriskImageDynaLib;
      
      private var _94627080check:BriskImageDynaLib;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isDirty:Boolean;
      
      private var _data:DepartmentProfessionalComponentVo;
      
      public function DepartmentProfessionalSlotCheckComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr50);
         }
         this.mxmlContent = [this._DepartmentProfessionalSlotCheckComponent_Group2_c()];
         addr50:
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
                  if(_loc2_ || _loc3_)
                  {
                     return;
                  }
               }
               §§goto(addr43);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr43:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      public function set data(param1:DepartmentProfessionalComponentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
                  this._data = param1;
                  if(_loc3_ || _loc3_)
                  {
                     this._isDirty = true;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr65);
         }
         invalidateProperties();
         addr65:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.commitProperties();
            if(!(_loc2_ && _loc2_))
            {
               §§push(this._data);
               if(_loc1_)
               {
                  §§push(§§pop());
                  if(_loc1_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                           §§pop();
                           if(_loc1_ || Boolean(this))
                           {
                              §§push(this._isDirty);
                              if(_loc1_ || _loc2_)
                              {
                              }
                           }
                           addr128:
                           this.icon.dynaBmpSourceName = this._data.professionalBmpName;
                           addr125:
                           if(!(_loc2_ && _loc2_))
                           {
                              addr136:
                              §§push(this.bg);
                              if(_loc1_)
                              {
                                 §§push("gui_popups_optionsPopup");
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       addr156:
                                       §§push(this.check);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          §§push("gui_infield_gui_infolayer");
                                          if(_loc1_)
                                          {
                                             §§pop().dynaLibName = §§pop();
                                             if(_loc2_)
                                             {
                                             }
                                          }
                                          addr199:
                                          §§pop().dynaBmpSourceName = §§pop();
                                          if(_loc1_)
                                          {
                                          }
                                       }
                                       §§pop().dynaBmpSourceName = "checkmark_grey_small";
                                       addr223:
                                       if(!_loc2_)
                                       {
                                          addr227:
                                          TweenMax.to(this.icon,0,{
                                             "colorMatrixFilter":{"saturation":0},
                                             "colorTransform":{
                                                "tint":15263976,
                                                "tintAmount":0.74
                                             }
                                          });
                                       }
                                    }
                                    §§goto(addr243);
                                 }
                                 addr206:
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§goto(addr223);
                                    §§push(this.check);
                                 }
                                 §§goto(addr227);
                              }
                              §§goto(addr206);
                              §§push("options_bg_off");
                           }
                        }
                        §§push(§§pop());
                        if(_loc1_ || _loc2_)
                        {
                        }
                     }
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           this._isDirty = false;
                           if(_loc1_)
                           {
                              §§push(this.icon);
                              if(!_loc2_)
                              {
                                 §§push(this._data);
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop().professionalSWFName);
                                    if(_loc1_)
                                    {
                                       §§pop().dynaSWFFileName = §§pop();
                                       if(!(_loc2_ && _loc1_))
                                       {
                                          §§push(this.icon);
                                          if(_loc1_)
                                          {
                                          }
                                          §§goto(addr125);
                                       }
                                    }
                                 }
                                 §§goto(addr128);
                              }
                              §§push(this._data);
                              if(_loc1_)
                              {
                                 §§push(§§pop().professionalLibName);
                                 if(_loc1_ || Boolean(this))
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(!_loc2_)
                                    {
                                       §§goto(addr128);
                                    }
                                    §§goto(addr156);
                                 }
                              }
                              §§goto(addr128);
                           }
                        }
                        §§goto(addr136);
                     }
                     §§goto(addr243);
                  }
                  addr174:
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        §§push(this.bg);
                        if(!_loc2_)
                        {
                           §§push("options_bg_on");
                           if(_loc1_)
                           {
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc2_)
                              {
                              }
                           }
                           §§goto(addr227);
                        }
                        §§goto(addr206);
                     }
                     §§goto(addr243);
                  }
                  else
                  {
                     §§push(this.bg);
                  }
                  §§goto(addr136);
               }
               addr173:
               §§goto(addr174);
               §§push(§§pop().positionOccupied);
            }
            §§goto(addr173);
            §§push(this._data);
         }
         §§push(this.check);
         if(!(_loc2_ && _loc2_))
         {
            §§push("checkmark_green_small");
            if(!_loc2_)
            {
               §§goto(addr199);
            }
            addr243:
            return;
         }
         §§goto(addr156);
         §§goto(addr156);
      }
      
      private function _DepartmentProfessionalSlotCheckComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._DepartmentProfessionalSlotCheckComponent_BriskImageDynaLib1_c(),this._DepartmentProfessionalSlotCheckComponent_VGroup1_c(),this._DepartmentProfessionalSlotCheckComponent_VGroup2_c(),this._DepartmentProfessionalSlotCheckComponent_BriskImageDynaLib4_i()];
            if(_loc3_)
            {
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr60:
         return _loc1_;
      }
      
      private function _DepartmentProfessionalSlotCheckComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "options_frame";
            if(_loc2_)
            {
            }
            §§goto(addr59);
         }
         _loc1_.dynaLibName = "gui_popups_optionsPopup";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr59);
               }
            }
         }
         addr59:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _DepartmentProfessionalSlotCheckComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.width = 39;
            if(_loc3_)
            {
               _loc1_.height = 37;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ && _loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._DepartmentProfessionalSlotCheckComponent_BriskImageDynaLib2_i()];
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr91);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr91);
            }
         }
         addr91:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _DepartmentProfessionalSlotCheckComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "options_bg_on";
            if(_loc3_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.dynaLibName = "gui_popups_optionsPopup";
         if(!(_loc2_ && _loc2_))
         {
            addr42:
            _loc1_.id = "bg";
            if(!_loc2_)
            {
               addr47:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.bg = _loc1_;
               if(_loc3_)
               {
                  BindingManager.executeBindings(this,"bg",this.bg);
               }
            }
            return _loc1_;
         }
         §§goto(addr47);
      }
      
      private function _DepartmentProfessionalSlotCheckComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 39;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.height = 37;
               if(_loc2_)
               {
               }
               addr68:
               _loc1_.mxmlContent = [this._DepartmentProfessionalSlotCheckComponent_BriskImageDynaLib3_i()];
               if(_loc3_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr75);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         addr75:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _DepartmentProfessionalSlotCheckComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "icon_badges";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
               if(_loc2_)
               {
               }
               §§goto(addr57);
            }
         }
         _loc1_.id = "icon";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr57:
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc2_))
                  {
                     addr74:
                     this.icon = _loc1_;
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr90);
                  }
                  BindingManager.executeBindings(this,"icon",this.icon);
                  addr90:
                  return _loc1_;
               }
            }
         }
         §§goto(addr74);
      }
      
      private function _DepartmentProfessionalSlotCheckComponent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "checkmark_green_small";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_infield_gui_infolayer";
               if(!_loc3_)
               {
                  _loc1_.right = -10;
                  if(!_loc3_)
                  {
                     _loc1_.top = -3;
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr56:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                        addr88:
                        BindingManager.executeBindings(this,"check",this.check);
                     }
                     this.check = _loc1_;
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr88);
                     }
                  }
                  _loc1_.id = "check";
                  if(!_loc3_)
                  {
                     §§goto(addr56);
                  }
               }
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr56);
         }
         addr94:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bg() : BriskImageDynaLib
      {
         return this._3141bg;
      }
      
      public function set bg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3141bg;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._3141bg = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bg",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get check() : BriskImageDynaLib
      {
         return this._94627080check;
      }
      
      public function set check(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._94627080check;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._94627080check = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"check",_loc2_,param1));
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
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3226745icon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._3226745icon = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

