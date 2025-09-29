package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.SecurityStatusComponentVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class SecurityStatusCheckItemRenderer extends ItemRenderer
   {
      private var _93494179badge:BriskImageDynaLib;
      
      private var _3016401base:BriskImageDynaLib;
      
      private var _94627080check:BriskImageDynaLib;
      
      private var _1674318617divider:BriskImageDynaLib;
      
      private var _722296940securityLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:SecurityStatusComponentVo;
      
      private var _isDirty:Boolean;
      
      private var _labelText:String;
      
      public function SecurityStatusCheckItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(!(_loc2_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
            }
            this.mxmlContent = [this._SecurityStatusCheckItemRenderer_HGroup1_c()];
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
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
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(param1 is SecurityStatusComponentVo);
            if(_loc3_)
            {
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§push(RandomUtilities.isEqual(param1,this._data));
                  }
               }
            }
            if(!§§pop())
            {
               if(_loc3_ || _loc3_)
               {
                  this._data = param1 as SecurityStatusComponentVo;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr68:
                  invalidateProperties();
               }
               this._isDirty = true;
               if(_loc3_)
               {
                  §§goto(addr68);
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc1_))
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._data);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(!_loc2_)
                  {
                     §§push(§§pop());
                     if(!_loc2_)
                     {
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§pop();
                              addr318:
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(this._isDirty);
                                 if(_loc3_ || _loc1_)
                                 {
                                    §§push(§§pop());
                                    if(_loc2_ && Boolean(this))
                                    {
                                    }
                                    addr223:
                                    §§push(§§pop());
                                 }
                              }
                              §§push(this.base);
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§push("batchbase_red");
                                 if(!_loc2_)
                                 {
                                    addr330:
                                    §§pop().dynaBmpSourceName = §§pop();
                                    if(_loc3_)
                                    {
                                       §§push(this.securityLabel);
                                       if(!(_loc2_ && _loc3_))
                                       {
                                          §§push("styleName");
                                          if(_loc3_)
                                          {
                                             §§push("securityNeg");
                                             if(_loc3_)
                                             {
                                                §§pop().setStyle(§§pop(),§§pop());
                                                if(_loc3_)
                                                {
                                                   addr358:
                                                   var _loc1_:*;
                                                   this.check.visible = _loc1_ = true;
                                                   addr361:
                                                   this.check.includeInLayout = _loc1_;
                                                   addr351:
                                                   addr360:
                                                   addr359:
                                                   addr357:
                                                   addr356:
                                                   addr355:
                                                   addr353:
                                                   if(!(_loc2_ && _loc1_))
                                                   {
                                                      addr458:
                                                      this.securityLabel.text = this._labelText;
                                                      addr456:
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         §§push(this.badge);
                                                         if(!_loc2_)
                                                         {
                                                            §§push("gui_infield_gui_infolayer");
                                                            if(!(_loc2_ && _loc1_))
                                                            {
                                                               §§pop().dynaLibName = §§pop();
                                                               if(_loc2_ && _loc1_)
                                                               {
                                                               }
                                                               addr591:
                                                               this.badge.dynaBmpSourceName = "badge_hospital";
                                                               addr588:
                                                               if(_loc2_)
                                                               {
                                                               }
                                                            }
                                                            addr564:
                                                            §§pop().dynaBmpSourceName = §§pop();
                                                            if(_loc2_ && _loc2_)
                                                            {
                                                               §§goto(addr588);
                                                            }
                                                            else
                                                            {
                                                               addr572:
                                                            }
                                                         }
                                                         addr556:
                                                         §§push("badge_police");
                                                         if(!(_loc2_ && Boolean(this)))
                                                         {
                                                            §§goto(addr564);
                                                         }
                                                         §§goto(addr591);
                                                      }
                                                   }
                                                   addr527:
                                                }
                                                §§goto(addr603);
                                             }
                                             addr547:
                                             §§push(this.badge);
                                             if(_loc3_ || _loc2_)
                                             {
                                                §§goto(addr556);
                                             }
                                             §§goto(addr591);
                                          }
                                          addr453:
                                          §§pop().setStyle(§§pop(),§§pop());
                                          if(!_loc2_)
                                          {
                                             §§goto(addr456);
                                          }
                                          §§goto(addr547);
                                       }
                                       else
                                       {
                                          addr426:
                                          §§push("styleName");
                                          if(!_loc3_)
                                          {
                                             addr452:
                                             §§push("securityNeg");
                                          }
                                          §§goto(addr453);
                                       }
                                       if(_loc3_)
                                       {
                                          §§pop().setStyle(§§pop(),§§pop());
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr603);
                                       }
                                       else
                                       {
                                          §§goto(addr453);
                                       }
                                    }
                                    addr594:
                                    §§push(this.divider);
                                    §§push(this._data.lastInList);
                                    if(!_loc2_)
                                    {
                                       §§push(!§§pop());
                                    }
                                    §§pop().visible = §§pop();
                                    §§goto(addr603);
                                 }
                                 addr488:
                                 §§push(this._data);
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop().department);
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§push(ServerTagConstants.FIRE_DEPARTMENT);
                                       if(!_loc2_)
                                       {
                                          if(§§pop() == §§pop())
                                          {
                                             if(_loc3_)
                                             {
                                                §§push(this.badge);
                                                if(!(_loc2_ && _loc1_))
                                                {
                                                   §§push("badge_fire");
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      §§pop().dynaBmpSourceName = §§pop();
                                                      if(_loc3_)
                                                      {
                                                         §§goto(addr527);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr572);
                                                      }
                                                   }
                                                   §§goto(addr603);
                                                }
                                                else
                                                {
                                                   §§goto(addr591);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(this._data);
                                             if(_loc2_)
                                             {
                                             }
                                             addr582:
                                             §§push(§§pop().department);
                                          }
                                          §§goto(addr594);
                                       }
                                       addr539:
                                       if(§§pop() == §§pop())
                                       {
                                          if(!(_loc2_ && _loc3_))
                                          {
                                             §§goto(addr547);
                                          }
                                          §§goto(addr603);
                                       }
                                       else
                                       {
                                          §§goto(addr582);
                                          §§push(this._data);
                                       }
                                       §§goto(addr594);
                                    }
                                    addr585:
                                    if(§§pop() == ServerTagConstants.HOSPITAL)
                                    {
                                       if(_loc3_)
                                       {
                                          §§goto(addr591);
                                       }
                                    }
                                    §§goto(addr594);
                                 }
                              }
                              else
                              {
                                 addr406:
                                 §§push("batchbase_green");
                                 if(_loc3_ || _loc2_)
                                 {
                                    addr414:
                                    §§pop().dynaBmpSourceName = §§pop();
                                    if(!(_loc2_ && _loc3_))
                                    {
                                       §§push(this.securityLabel);
                                       if(!_loc2_)
                                       {
                                          §§goto(addr426);
                                       }
                                       §§goto(addr458);
                                    }
                                    §§goto(addr527);
                                 }
                                 §§goto(addr488);
                              }
                              addr439:
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc3_ || _loc1_)
                              {
                                 §§push(this.securityLabel);
                                 if(_loc3_)
                                 {
                                    §§goto(addr452);
                                    §§push("styleName");
                                 }
                                 §§goto(addr458);
                              }
                              §§goto(addr488);
                           }
                           addr227:
                           §§pop();
                           if(!_loc2_)
                           {
                              §§push(this._data);
                              if(!_loc2_)
                              {
                                 addr234:
                                 §§push(§§pop().requiredGrade);
                                 if(_loc3_)
                                 {
                                    §§push(§§pop() <= this._data.actualGrade);
                                 }
                                 §§goto(addr439);
                              }
                              else
                              {
                                 addr392:
                                 §§push(§§pop().actualGrade);
                              }
                              addr394:
                              addr393:
                              if(§§pop() > 0)
                              {
                                 if(_loc3_)
                                 {
                                    addr397:
                                    §§push(this.base);
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§goto(addr406);
                                    }
                                    §§goto(addr439);
                                 }
                                 §§goto(addr458);
                              }
                              else
                              {
                                 §§push(this.base);
                              }
                              §§goto(addr439);
                              §§push("batchbase_red");
                           }
                           §§push(this.securityLabel);
                           if(_loc3_)
                           {
                              §§push("styleName");
                              if(!_loc2_)
                              {
                                 §§push("securityPos");
                                 if(_loc3_)
                                 {
                                    §§pop().setStyle(§§pop(),§§pop());
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       addr304:
                                       §§goto(addr351);
                                    }
                                    §§goto(addr458);
                                 }
                                 §§goto(addr547);
                              }
                              §§goto(addr453);
                           }
                           else
                           {
                              §§goto(addr426);
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              this._isDirty = false;
                              if(_loc3_)
                              {
                                 §§push(this.check);
                                 if(_loc3_ || _loc2_)
                                 {
                                    §§push(this.check);
                                    if(!(_loc2_ && _loc3_))
                                    {
                                       §§push(false);
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§push(§§pop());
                                          if(_loc3_ || _loc1_)
                                          {
                                             _loc1_ = §§pop();
                                             if(_loc3_ || Boolean(this))
                                             {
                                                §§pop().visible = §§pop();
                                                if(_loc3_)
                                                {
                                                   §§push(_loc1_);
                                                   if(!_loc2_)
                                                   {
                                                      if(!_loc2_)
                                                      {
                                                         §§pop().includeInLayout = §§pop();
                                                         if(!(_loc2_ && _loc1_))
                                                         {
                                                            §§push(this.base);
                                                            if(_loc3_ || Boolean(this))
                                                            {
                                                               §§push("gui_popups_emergencyBook");
                                                               if(_loc3_ || _loc2_)
                                                               {
                                                                  §§pop().dynaLibName = §§pop();
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§push(this._data);
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§push(§§pop().showChecks);
                                                                        if(_loc3_)
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc2_)
                                                                              {
                                                                              }
                                                                              §§goto(addr591);
                                                                           }
                                                                           else
                                                                           {
                                                                              this._labelText = this._data.actualGrade.toString();
                                                                              if(!(_loc2_ && Boolean(this)))
                                                                              {
                                                                                 §§push(this._data);
                                                                                 if(!(_loc2_ && _loc1_))
                                                                                 {
                                                                                    §§goto(addr392);
                                                                                 }
                                                                                 §§goto(addr582);
                                                                              }
                                                                           }
                                                                           §§goto(addr351);
                                                                        }
                                                                        §§goto(addr227);
                                                                     }
                                                                     addr204:
                                                                     §§push(§§pop().requiredGrade);
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§push(0);
                                                                        if(!(_loc2_ && _loc1_))
                                                                        {
                                                                           §§push(§§pop() > §§pop());
                                                                           if(_loc3_ || _loc1_)
                                                                           {
                                                                              §§goto(addr223);
                                                                           }
                                                                        }
                                                                        §§goto(addr394);
                                                                     }
                                                                     §§goto(addr393);
                                                                  }
                                                                  addr200:
                                                                  §§push(this._data);
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§goto(addr204);
                                                                  }
                                                                  §§goto(addr234);
                                                               }
                                                               §§goto(addr414);
                                                            }
                                                            §§goto(addr394);
                                                         }
                                                         §§goto(addr397);
                                                      }
                                                      §§goto(addr361);
                                                   }
                                                   §§goto(addr360);
                                                }
                                                §§goto(addr359);
                                             }
                                             §§goto(addr358);
                                          }
                                          §§goto(addr357);
                                       }
                                       §§goto(addr356);
                                    }
                                    §§goto(addr355);
                                 }
                                 addr189:
                                 §§push("gui_infield_gui_infolayer");
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§pop().dynaLibName = §§pop();
                                    if(_loc3_)
                                    {
                                       §§goto(addr200);
                                    }
                                 }
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(_loc3_)
                                 {
                                    §§goto(addr318);
                                 }
                                 §§goto(addr594);
                              }
                              addr180:
                              §§push(this.check);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§goto(addr189);
                              }
                              addr253:
                              §§push("checkmark_green_small");
                              if(_loc3_)
                              {
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(_loc3_)
                                 {
                                    §§push(this.base);
                                    if(_loc3_ || _loc1_)
                                    {
                                       §§push("batchbase_green");
                                       if(_loc3_)
                                       {
                                          §§pop().dynaBmpSourceName = §§pop();
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             §§goto(addr227);
                                          }
                                          else
                                          {
                                             §§goto(addr318);
                                          }
                                       }
                                       §§goto(addr330);
                                    }
                                    §§goto(addr406);
                                 }
                                 §§goto(addr458);
                              }
                              else
                              {
                                 §§goto(addr189);
                              }
                           }
                           §§goto(addr572);
                        }
                        addr603:
                        return;
                     }
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                           §§goto(addr227);
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(this.check);
                        if(!(_loc2_ && _loc1_))
                        {
                           §§goto(addr253);
                        }
                        else
                        {
                           addr314:
                           §§push("checkmark_grey_small");
                        }
                        §§goto(addr189);
                     }
                     §§goto(addr227);
                  }
                  else
                  {
                     §§push(this.check);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§goto(addr314);
                     }
                  }
                  §§goto(addr353);
               }
               §§push(§§pop().department);
               if(_loc3_)
               {
                  §§push(ServerTagConstants.POLICE_DEPARTMENT);
                  if(_loc3_)
                  {
                     §§goto(addr539);
                  }
               }
               §§goto(addr585);
            }
            §§goto(addr458);
         }
         §§push(this);
         §§push(this._data.actualGrade + " / ");
         if(!(_loc2_ && _loc3_))
         {
            §§push(§§pop() + this._data.requiredGrade);
         }
         §§pop()._labelText = §§pop();
         if(!_loc2_)
         {
            §§goto(addr180);
         }
         §§goto(addr304);
      }
      
      private function _SecurityStatusCheckItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr77);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._SecurityStatusCheckItemRenderer_VGroup1_c(),this._SecurityStatusCheckItemRenderer_BriskImageDynaLib4_i()];
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         addr77:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SecurityStatusCheckItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.gap = 3;
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._SecurityStatusCheckItemRenderer_Group1_c(),this._SecurityStatusCheckItemRenderer_Group2_c(),this._SecurityStatusCheckItemRenderer_HGroup2_c()];
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr68:
         return _loc1_;
      }
      
      private function _SecurityStatusCheckItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 5;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr39);
         }
         _loc1_.document = this;
         addr39:
         return _loc1_;
      }
      
      private function _SecurityStatusCheckItemRenderer_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._SecurityStatusCheckItemRenderer_BriskImageDynaLib1_i(),this._SecurityStatusCheckItemRenderer_VGroup2_c(),this._SecurityStatusCheckItemRenderer_BriskImageDynaLib3_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _SecurityStatusCheckItemRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "batchbase_green";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.top = 15;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.id = "base";
                     if(_loc3_ || Boolean(this))
                     {
                        if(!_loc1_.document)
                        {
                           if(!_loc2_)
                           {
                              _loc1_.document = this;
                              if(_loc3_ || Boolean(_loc1_))
                              {
                              }
                           }
                        }
                     }
                  }
               }
            }
            this.base = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr100);
         }
         BindingManager.executeBindings(this,"base",this.base);
         addr100:
         return _loc1_;
      }
      
      private function _SecurityStatusCheckItemRenderer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._SecurityStatusCheckItemRenderer_BriskImageDynaLib2_i()];
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _SecurityStatusCheckItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.id = "badge";
            if(_loc2_ && _loc3_)
            {
            }
            addr74:
            BindingManager.executeBindings(this,"badge",this.badge);
            §§goto(addr80);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               addr80:
               return _loc1_;
            }
            §§goto(addr74);
         }
         this.badge = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr74);
      }
      
      private function _SecurityStatusCheckItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.right = -5;
            if(!_loc2_)
            {
               _loc1_.id = "check";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.check = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr80);
            }
         }
         BindingManager.executeBindings(this,"check",this.check);
         addr80:
         return _loc1_;
      }
      
      private function _SecurityStatusCheckItemRenderer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
               }
               §§goto(addr83);
            }
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._SecurityStatusCheckItemRenderer_LocaLabel1_i()];
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _SecurityStatusCheckItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.styleName = "securityPos";
            if(_loc2_)
            {
               _loc1_.id = "securityLabel";
               if(_loc2_)
               {
               }
               §§goto(addr74);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr74);
               }
            }
         }
         this.securityLabel = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            BindingManager.executeBindings(this,"securityLabel",this.securityLabel);
         }
         addr74:
         return _loc1_;
      }
      
      private function _SecurityStatusCheckItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "good_divider";
               if(!_loc3_)
               {
                  _loc1_.height = 70;
                  if(_loc2_)
                  {
                     _loc1_.id = "divider";
                     if(!(_loc3_ && Boolean(this)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && _loc2_)
                           {
                           }
                        }
                        addr78:
                        this.divider = _loc1_;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           addr88:
                           BindingManager.executeBindings(this,"divider",this.divider);
                        }
                     }
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr78);
         }
         §§goto(addr88);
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
               if(_loc4_ || Boolean(param1))
               {
                  this._93494179badge = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badge",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get base() : BriskImageDynaLib
      {
         return this._3016401base;
      }
      
      public function set base(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3016401base;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"base",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._3016401base = param1;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr48);
         }
         addr62:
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
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._94627080check = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"check",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get divider() : BriskImageDynaLib
      {
         return this._1674318617divider;
      }
      
      public function set divider(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1674318617divider;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1674318617divider = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"divider",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get securityLabel() : LocaLabel
      {
         return this._722296940securityLabel;
      }
      
      public function set securityLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._722296940securityLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._722296940securityLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityLabel",_loc2_,param1));
         addr73:
      }
   }
}

