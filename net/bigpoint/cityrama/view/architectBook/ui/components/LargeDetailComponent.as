package net.bigpoint.cityrama.view.architectBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flashx.textLayout.conversion.TextConverter;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.CenterItemDataVo;
   import net.bigpoint.cityrama.model.level.vo.MixedItemTypesVo;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.LargeDetailComponentGoodSkin;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.LargeDetailComponentLockedSkin;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.LargeDetailComponentNoPermissionAvailableSkin;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.LargeDetailComponentNormalSkin;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.LargeDetailComponentPermissionAvailableSkin;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.LargeDetailComponentPremiumSkin;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class LargeDetailComponent extends SkinnableComponent
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && LargeDetailComponent))
      {
         _skinParts = {
            "image":true,
            "amountLabel":false,
            "permissionFeatureButton":false,
            "sizeLabel":false,
            "bottomStickerComponent":false,
            "checkmark":false,
            "itemLabel":false,
            "backgroundPrint":false
         };
      }
      
      private var _itemIndex:int;
      
      private var _data:Object;
      
      private var _showBottomSticker:Boolean = true;
      
      private var _buttonInfos:CenterItemDataVo;
      
      public var image:BriskImageDynaLib;
      
      public var backgroundPrint:BriskImageDynaLib;
      
      public var bottomStickerComponent:Group;
      
      public var itemLabel:LocaLabel;
      
      public var amountLabel:LocaLabel;
      
      public var sizeLabel:LocaLabel;
      
      public var checkmark:BriskImageDynaLib;
      
      public var permissionFeatureButton:DynamicImageButton;
      
      private var _activeTextFlowString:String;
      
      public function LargeDetailComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      public function get itemIndex() : int
      {
         return this._itemIndex;
      }
      
      public function set data(param1:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:BlueprintVo = null;
         if(_loc3_)
         {
            this._data = param1;
            if(!_loc4_)
            {
               §§push(this._data is BlueprintVo);
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        _loc2_ = this._data as BlueprintVo;
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(_loc2_.locked);
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              if(§§pop())
                              {
                                 if(!_loc4_)
                                 {
                                    setStyle("skinClass",LargeDetailComponentLockedSkin);
                                    if(!(_loc4_ && Boolean(param1)))
                                    {
                                       §§push(this);
                                       §§push(LocaUtils);
                                       §§push("rcl.booklayer.architect");
                                       §§push("rcl.booklayer.architect.requiredLevel");
                                       §§push("<font size=\'18\'>");
                                       if(_loc3_ || Boolean(param1))
                                       {
                                          §§push(§§pop() + _loc2_.unlockLvl);
                                          if(_loc4_ && _loc3_)
                                          {
                                          }
                                          addr97:
                                          §§pop()._activeTextFlowString = §§pop().getString(§§pop(),§§pop(),null);
                                          if(!(_loc3_ || _loc3_))
                                          {
                                             addr155:
                                             setStyle("skinClass",LargeDetailComponentPermissionAvailableSkin);
                                             if(_loc4_ && Boolean(param1))
                                             {
                                                addr185:
                                                this._activeTextFlowString = "";
                                                if(!_loc4_)
                                                {
                                                   addr190:
                                                }
                                             }
                                          }
                                       }
                                       §§goto(addr97);
                                       §§push(§§pop() + "</font>");
                                    }
                                    §§goto(addr190);
                                 }
                              }
                              else
                              {
                                 §§push(_loc2_.permission.permissionsLeft > 0);
                                 if(!(_loc4_ && Boolean(_loc2_)))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    addr147:
                                    if(§§pop())
                                    {
                                       if(_loc3_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr155);
                                       }
                                       addr173:
                                       §§goto(addr190);
                                    }
                                    else
                                    {
                                       setStyle("skinClass",LargeDetailComponentNoPermissionAvailableSkin);
                                       if(_loc3_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr185);
                                       }
                                    }
                                 }
                                 addr146:
                                 §§goto(addr147);
                                 §§push(!§§pop());
                              }
                              §§goto(addr264);
                           }
                           §§pop();
                           if(_loc3_)
                           {
                              §§push(_loc2_.state == BlueprintVo.STATE_DOESNT_NEED_PERMISSION);
                              if(!(_loc4_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr146);
                              }
                              §§goto(addr147);
                           }
                           §§goto(addr155);
                        }
                        this._activeTextFlowString = _loc2_.buildPermissionAmount.toString();
                        if(_loc3_)
                        {
                           §§goto(addr173);
                        }
                        §§goto(addr264);
                     }
                     else
                     {
                        addr219:
                        §§push((this._data as MixedItemTypesVo).specialHighlighting);
                     }
                     §§goto(addr262);
                  }
                  else
                  {
                     §§push(this._data is MixedItemTypesVo);
                     if(_loc3_)
                     {
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                     addr233:
                  }
                  else
                  {
                     setStyle("skinClass",LargeDetailComponentNormalSkin);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr262);
                  }
                  §§goto(addr258);
               }
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§push((this._data as MixedItemTypesVo).type);
                     if(_loc3_)
                     {
                        §§push(MixedItemTypesVo.PLAYFIELDITEM);
                        if(_loc3_ || Boolean(param1))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc3_)
                              {
                                 §§goto(addr219);
                              }
                              §§goto(addr258);
                           }
                           else
                           {
                              §§push((this._data as MixedItemTypesVo).type);
                           }
                        }
                        addr255:
                        if(§§pop() == §§pop())
                        {
                           if(!_loc4_)
                           {
                              addr258:
                              setStyle("skinClass",LargeDetailComponentGoodSkin);
                              §§goto(addr262);
                           }
                        }
                     }
                     §§goto(addr255);
                     §§push(MixedItemTypesVo.GOOD);
                  }
               }
               §§goto(addr262);
            }
            setStyle("skinClass",LargeDetailComponentPremiumSkin);
            if(_loc3_)
            {
               §§goto(addr233);
            }
            else
            {
               §§goto(addr258);
            }
         }
         addr262:
         invalidateProperties();
         addr264:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:BlueprintVo = null;
         var _loc2_:* = null;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            super.commitProperties();
            if(!(_loc3_ && _loc3_))
            {
               if(this._data)
               {
                  if(_loc4_)
                  {
                     §§push(this._data is BlueprintVo);
                     if(_loc4_)
                     {
                        if(§§pop())
                        {
                           if(!_loc3_)
                           {
                              _loc1_ = this._data as BlueprintVo;
                              if(_loc4_)
                              {
                                 §§push(this.image);
                                 if(_loc4_)
                                 {
                                    §§pop().dynaLibName = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(_loc1_.configObj);
                                    addr412:
                                    if(_loc4_)
                                    {
                                       §§push(this.image);
                                    }
                                    _loc2_ = "unlimited";
                                    if(_loc4_ || _loc3_)
                                    {
                                       addr421:
                                       skin.currentState = _loc2_;
                                       if(!(_loc3_ && Boolean(_loc2_)))
                                       {
                                          addr431:
                                          this.bottomStickerComponent.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permissions");
                                          if(_loc3_ && Boolean(_loc1_))
                                          {
                                          }
                                       }
                                    }
                                 }
                                 §§push("FieldItem_");
                                 if(!_loc3_)
                                 {
                                    §§push(§§pop() + _loc1_.configObj.gfxId);
                                    if(_loc4_)
                                    {
                                       §§push(§§pop() + "_level1_big");
                                    }
                                 }
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(!_loc3_)
                                 {
                                    §§push(this.sizeLabel);
                                    if(_loc4_ || _loc3_)
                                    {
                                       addr123:
                                       if(§§pop())
                                       {
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             §§push(this.sizeLabel);
                                          }
                                       }
                                       §§push(this.showBottomSticker);
                                       if(_loc4_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc4_)
                                             {
                                                §§push(_loc1_.locked);
                                                if(!_loc3_)
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(!_loc3_)
                                                      {
                                                         §§push(this.amountLabel);
                                                         if(!_loc3_)
                                                         {
                                                            if(§§pop())
                                                            {
                                                               addr391:
                                                               if(_loc4_)
                                                               {
                                                                  §§push(this.amountLabel);
                                                               }
                                                               §§push(this.itemLabel);
                                                               if(_loc4_ || Boolean(_loc1_))
                                                               {
                                                                  addr404:
                                                                  §§pop().text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.unlimitedPermissions");
                                                                  if(!(_loc3_ && Boolean(_loc2_)))
                                                                  {
                                                                     §§goto(addr412);
                                                                  }
                                                                  §§goto(addr421);
                                                               }
                                                            }
                                                            addr156:
                                                            §§push(this.itemLabel);
                                                            if(_loc4_ || Boolean(_loc2_))
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(!_loc3_)
                                                                  {
                                                                     §§push(_loc1_.permission);
                                                                     if(_loc4_)
                                                                     {
                                                                        §§push(§§pop().permissionsLeft);
                                                                        if(!(_loc3_ && Boolean(_loc1_)))
                                                                        {
                                                                           §§push(0);
                                                                           if(!(_loc3_ && Boolean(_loc2_)))
                                                                           {
                                                                              §§push(§§pop() > §§pop());
                                                                              if(_loc4_)
                                                                              {
                                                                                 if(§§pop())
                                                                                 {
                                                                                    if(_loc4_)
                                                                                    {
                                                                                       §§pop();
                                                                                       if(_loc4_ || _loc3_)
                                                                                       {
                                                                                          addr294:
                                                                                          §§push(_loc1_.state);
                                                                                          if(_loc4_)
                                                                                          {
                                                                                             §§push(§§pop() == BlueprintVo.STATE_DOESNT_NEED_PERMISSION);
                                                                                             if(!_loc3_)
                                                                                             {
                                                                                                §§push(!§§pop());
                                                                                                if(_loc4_ || Boolean(_loc1_))
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                             addr227:
                                                                                             if(§§pop())
                                                                                             {
                                                                                                if(!(_loc3_ && Boolean(_loc1_)))
                                                                                                {
                                                                                                   §§push("construct");
                                                                                                   if(_loc4_ || Boolean(_loc2_))
                                                                                                   {
                                                                                                      _loc2_ = §§pop();
                                                                                                      if(_loc3_)
                                                                                                      {
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                                §§goto(addr412);
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                §§push("instant");
                                                                                                if(_loc4_ || Boolean(_loc1_))
                                                                                                {
                                                                                                   _loc2_ = §§pop();
                                                                                                   if(_loc3_ && Boolean(_loc1_))
                                                                                                   {
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                             addr380:
                                                                                             _loc2_ = §§pop();
                                                                                             if(!_loc3_)
                                                                                             {
                                                                                                addr383:
                                                                                                §§push(_loc1_.permission);
                                                                                             }
                                                                                          }
                                                                                          §§push(§§pop() + "Premium");
                                                                                          if(!_loc3_)
                                                                                          {
                                                                                             _loc2_ = §§pop();
                                                                                             if(_loc3_)
                                                                                             {
                                                                                                addr372:
                                                                                                §§push(_loc1_.specialHighlighting);
                                                                                             }
                                                                                             §§goto(addr421);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             addr364:
                                                                                             _loc2_ = §§pop();
                                                                                             if(!(_loc3_ && _loc3_))
                                                                                             {
                                                                                                §§goto(addr372);
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr391);
                                                                                       }
                                                                                       addr270:
                                                                                       §§push(this.itemLabel);
                                                                                       if(!(_loc3_ && Boolean(this)))
                                                                                       {
                                                                                          §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.permissionsPremium"));
                                                                                          if(_loc4_)
                                                                                          {
                                                                                             §§pop().text = §§pop();
                                                                                             if(!(_loc3_ && Boolean(_loc2_)))
                                                                                             {
                                                                                                §§goto(addr294);
                                                                                                §§push(_loc2_);
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                addr356:
                                                                                                §§push("normal");
                                                                                                if(!(_loc3_ && Boolean(_loc2_)))
                                                                                                {
                                                                                                   §§goto(addr364);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr380);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             addr324:
                                                                                             §§pop().text = §§pop();
                                                                                             if(_loc3_ && Boolean(this))
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    addr374:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(_loc3_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr383);
                                                                                 }
                                                                                 if(§§pop())
                                                                                 {
                                                                                    if(_loc4_)
                                                                                    {
                                                                                       §§push(_loc1_.hasConstructionSteps);
                                                                                       if(!_loc3_)
                                                                                       {
                                                                                          §§goto(addr227);
                                                                                       }
                                                                                       §§goto(addr374);
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(this.itemLabel);
                                                                                    if(!_loc3_)
                                                                                    {
                                                                                       §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.buyPermissions"));
                                                                                       if(_loc4_)
                                                                                       {
                                                                                          addr353:
                                                                                          §§pop().text = §§pop();
                                                                                          if(_loc4_)
                                                                                          {
                                                                                             §§goto(addr356);
                                                                                          }
                                                                                          §§goto(addr421);
                                                                                       }
                                                                                       §§goto(addr404);
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                           addr388:
                                                                           if(§§pop() == §§pop())
                                                                           {
                                                                              if(!_loc3_)
                                                                              {
                                                                                 §§goto(addr391);
                                                                              }
                                                                           }
                                                                           §§goto(addr421);
                                                                        }
                                                                        addr387:
                                                                        §§goto(addr388);
                                                                        §§push(-1);
                                                                     }
                                                                     §§goto(addr387);
                                                                     §§push(§§pop().config.initialPermissions);
                                                                  }
                                                               }
                                                               §§goto(addr431);
                                                            }
                                                         }
                                                         §§pop().text = this._activeTextFlowString;
                                                         if(!(_loc3_ && Boolean(_loc2_)))
                                                         {
                                                            §§goto(addr156);
                                                         }
                                                         §§goto(addr412);
                                                      }
                                                      §§push(_loc1_.specialHighlighting);
                                                      if(_loc4_)
                                                      {
                                                      }
                                                      §§goto(addr374);
                                                   }
                                                   else
                                                   {
                                                      §§push(this.itemLabel);
                                                   }
                                                   §§pop().textFlow = TextConverter.importToFlow(this._activeTextFlowString,TextConverter.TEXT_FIELD_HTML_FORMAT);
                                                }
                                             }
                                             addr332:
                                             skin.currentState = _loc2_;
                                             if(_loc4_ || Boolean(this))
                                             {
                                                §§goto(addr431);
                                             }
                                             else
                                             {
                                                §§goto(addr421);
                                             }
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc4_)
                                          {
                                             §§goto(addr270);
                                          }
                                          §§goto(addr332);
                                       }
                                       else
                                       {
                                          §§push(this.itemLabel);
                                          if(_loc4_)
                                          {
                                             §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.permissions"));
                                             if(_loc4_ || Boolean(_loc1_))
                                             {
                                                §§goto(addr324);
                                             }
                                             else
                                             {
                                                §§goto(addr353);
                                             }
                                          }
                                       }
                                       §§goto(addr404);
                                    }
                                    §§push(_loc1_.configObj.sizeX + "x");
                                    if(!(_loc3_ && Boolean(_loc1_)))
                                    {
                                       §§push(§§pop() + _loc1_.configObj.sizeY);
                                    }
                                    §§pop().text = §§pop();
                                    if(_loc4_)
                                    {
                                       §§goto(addr123);
                                    }
                                    §§goto(addr332);
                                 }
                                 §§push("premium");
                                 if(!_loc3_)
                                 {
                                    §§goto(addr227);
                                 }
                                 §§goto(addr412);
                              }
                           }
                           else
                           {
                              addr511:
                              §§push(this.image);
                              if(_loc4_)
                              {
                                 addr624:
                                 §§push("FieldItem_");
                                 if(!_loc3_)
                                 {
                                    §§push((this._data as MixedItemTypesVo).gfxId);
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(_loc4_ || Boolean(_loc2_))
                                       {
                                          §§push(§§pop() + "_level1_big");
                                          if(_loc4_ || Boolean(this))
                                          {
                                             §§pop().dynaBmpSourceName = §§pop();
                                             if(!_loc3_)
                                             {
                                                §§push(this.sizeLabel);
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc4_ || Boolean(_loc2_)))
                                                      {
                                                         addr610:
                                                         §§push(this.image);
                                                         if(_loc3_)
                                                         {
                                                         }
                                                      }
                                                      addr629:
                                                      §§push("large_");
                                                      if(_loc3_ && _loc3_)
                                                      {
                                                      }
                                                      §§pop().dynaBmpSourceName = §§pop();
                                                   }
                                                   addr594:
                                                }
                                                addr569:
                                                §§push((this._data as MixedItemTypesVo).configItem.sizeX + "x");
                                                if(_loc4_ || Boolean(_loc1_))
                                                {
                                                   §§push(§§pop() + (this._data as MixedItemTypesVo).configItem.sizeY);
                                                }
                                                §§pop().text = §§pop();
                                                if(!_loc3_)
                                                {
                                                   §§goto(addr594);
                                                }
                                                else
                                                {
                                                   addr627:
                                                   §§goto(addr629);
                                                   §§push(this.image);
                                                }
                                             }
                                          }
                                       }
                                       §§push((this._data as MixedItemTypesVo).gfxId);
                                    }
                                    §§goto(addr629);
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§pop().dynaLibName = §§pop();
                                 if(_loc4_)
                                 {
                                    §§goto(addr627);
                                 }
                              }
                              §§push("gui_popups_largeGoodIcons");
                              if(_loc4_)
                              {
                                 §§goto(addr624);
                              }
                              §§goto(addr629);
                           }
                        }
                        else
                        {
                           §§push(this._data is MixedItemTypesVo);
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  §§push((this._data as MixedItemTypesVo).type);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(MixedItemTypesVo.PLAYFIELDITEM);
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc4_)
                           {
                              §§push(this.image);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§pop().dynaLibName = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO((this._data as MixedItemTypesVo).configItem);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§goto(addr511);
                                 }
                                 §§goto(addr627);
                              }
                              §§goto(addr511);
                           }
                        }
                        else
                        {
                           §§push((this._data as MixedItemTypesVo).type);
                        }
                     }
                     addr602:
                     if(§§pop() == §§pop())
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                           §§goto(addr610);
                        }
                        §§goto(addr627);
                     }
                  }
                  §§goto(addr602);
                  §§push(MixedItemTypesVo.GOOD);
               }
            }
            return;
         }
         §§goto(addr569);
         §§push(this.sizeLabel);
      }
      
      public function set itemIndex(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this._itemIndex != param1)
            {
               if(_loc2_)
               {
                  this._itemIndex = param1;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               invalidateProperties();
            }
         }
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param2)))
         {
            super.partAdded(param1,param2);
            if(!_loc3_)
            {
               if(param2 == this.image)
               {
                  addr202:
                  if(!(_loc3_ && Boolean(param2)))
                  {
                     §§push(this.image);
                     if(_loc4_ || Boolean(this))
                     {
                        addr61:
                        §§push(false);
                        if(!_loc3_)
                        {
                           §§pop().mouseChildren = §§pop();
                           addr158:
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(this.image);
                           }
                        }
                        §§pop().mouseEnabled = §§pop();
                        if(_loc4_)
                        {
                        }
                        return;
                        addr251:
                     }
                     §§goto(addr61);
                     §§push(false);
                  }
                  §§push(this.sizeLabel);
                  §§push((this._data as MixedItemTypesVo).configItem.sizeX + "x");
                  if(_loc4_)
                  {
                     addr195:
                     §§push(§§pop() + (this._data as MixedItemTypesVo).configItem.sizeY);
                  }
                  §§pop().text = §§pop();
                  if(_loc3_ && _loc3_)
                  {
                     addr240:
                     this.bottomStickerComponent.visible = true;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr251);
                     }
                  }
                  §§goto(addr61);
               }
            }
            addr210:
            §§goto(addr61);
         }
         if(param2 == this.sizeLabel)
         {
            if(!(_loc3_ && _loc3_))
            {
               if(this._data)
               {
                  if(!_loc3_)
                  {
                     §§push(this._data is BlueprintVo);
                     if(!(_loc3_ && Boolean(param2)))
                     {
                        if(§§pop())
                        {
                           if(_loc4_)
                           {
                              §§push(this.sizeLabel);
                              if(_loc4_ || _loc3_)
                              {
                                 §§push((this._data as BlueprintVo).configObj.sizeX);
                                 if(_loc4_ || Boolean(param1))
                                 {
                                    §§push("x");
                                    if(!_loc3_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!(_loc3_ && Boolean(param1)))
                                       {
                                          §§push((this._data as BlueprintVo).configObj.sizeY);
                                          if(!_loc3_)
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(_loc3_ && Boolean(param1))
                                             {
                                                §§goto(addr195);
                                             }
                                             §§goto(addr240);
                                          }
                                          §§goto(addr195);
                                       }
                                       §§pop().text = §§pop();
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§goto(addr158);
                                       }
                                       else
                                       {
                                          addr222:
                                          §§push(this.showBottomSticker);
                                       }
                                    }
                                 }
                              }
                              §§goto(addr202);
                           }
                        }
                        else
                        {
                           §§push(this._data is MixedItemTypesVo);
                           if(_loc4_)
                           {
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc4_)
                           {
                              this.bottomStickerComponent.includeInLayout = true;
                              if(!_loc3_)
                              {
                                 §§goto(addr240);
                              }
                           }
                           addr258:
                           this.bottomStickerComponent.visible = false;
                        }
                        else
                        {
                           this.bottomStickerComponent.includeInLayout = false;
                           if(!_loc3_)
                           {
                              §§goto(addr258);
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                        §§goto(addr202);
                     }
                  }
                  §§goto(addr61);
               }
               §§goto(addr210);
            }
            if((this._data as MixedItemTypesVo).type == MixedItemTypesVo.PLAYFIELDITEM)
            {
               if(_loc4_)
               {
                  §§goto(addr202);
               }
               §§goto(addr240);
            }
            §§goto(addr210);
         }
         else if(param2 == this.bottomStickerComponent)
         {
            if(!(_loc3_ && Boolean(param2)))
            {
               §§goto(addr222);
            }
            §§goto(addr240);
         }
         §§goto(addr61);
      }
      
      private function handlePermissionFeatureClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            dispatchEvent(new Event("permissionFeatureClick"));
         }
      }
      
      public function get showBottomSticker() : Boolean
      {
         return this._showBottomSticker;
      }
      
      public function set showBottomSticker(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._showBottomSticker = param1;
            if(!_loc2_)
            {
               invalidateProperties();
            }
         }
      }
      
      public function set buttonInfos(param1:CenterItemDataVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._buttonInfos = param1;
         }
      }
   }
}

