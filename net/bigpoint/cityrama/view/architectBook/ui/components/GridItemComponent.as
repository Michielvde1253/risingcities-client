package net.bigpoint.cityrama.view.architectBook.ui.components
{
   import mx.core.UIComponent;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.level.vo.MixedItemTypesVo;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.GridItemEmptySkin;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.GridItemGoodSkin;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.GridItemLockedSkin;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.GridItemNormalSkin;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.GridItemPremiumSkin;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.RichText;
   import spark.components.supportClasses.ButtonBase;
   
   public class GridItemComponent extends ButtonBase
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         _skinParts = {
            "stickyTape":false,
            "image":false,
            "infoIcon":false,
            "costGroup":false,
            "iconDisplay":false,
            "currencyIcon":false,
            "itemLabel":false,
            "labelDisplay":false,
            "backgroundPrint":false,
            "newIcon":false
         };
      }
      
      private var _itemIndex:int;
      
      private var _data:*;
      
      private var _showPrice:Boolean = true;
      
      private var _showInfoIcon:Boolean = true;
      
      private var _showStickyTape:Boolean = true;
      
      private var _isDirty:Boolean;
      
      private var _showNewIcon:Boolean = false;
      
      public var image:BriskImageDynaLib;
      
      public var backgroundPrint:BriskImageDynaLib;
      
      public var itemLabel:RichText;
      
      public var costGroup:Group;
      
      public var infoIcon:BriskImageDynaLib;
      
      public var newIcon:BriskImageDynaLib;
      
      public var currencyIcon:BriskImageDynaLib;
      
      public var stickyTape:UIComponent;
      
      public function GridItemComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public function get itemIndex() : int
      {
         return this._itemIndex;
      }
      
      public function set data(param1:*) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(param1 == null)
            {
               if(!(_loc2_ && _loc2_))
               {
                  setStyle("skinClass",GridItemEmptySkin);
                  if(_loc3_ || _loc3_)
                  {
                     this._isDirty = true;
                     if(!_loc2_)
                     {
                        this._data = param1;
                        if(_loc3_)
                        {
                           invalidateProperties();
                           if(_loc3_ || _loc3_)
                           {
                           }
                           addr144:
                           setStyle("skinClass",GridItemPremiumSkin);
                           if(!_loc2_)
                           {
                              addr157:
                           }
                           else
                           {
                              addr210:
                           }
                        }
                        §§goto(addr253);
                     }
                  }
                  addr217:
               }
               §§goto(addr251);
            }
            §§push(RandomUtilities.isEqual(param1,this._data));
            if(_loc3_ || _loc3_)
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     this._isDirty = true;
                     if(_loc3_)
                     {
                        this._data = param1;
                        if(_loc3_)
                        {
                           §§push(this._data is BlueprintVo);
                           if(_loc3_ || param1)
                           {
                              if(§§pop())
                              {
                                 if(_loc3_ || param1)
                                 {
                                    §§push((this._data as BlueprintVo).locked);
                                    if(_loc3_ || _loc2_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc3_)
                                          {
                                             setStyle("skinClass",GridItemLockedSkin);
                                             if(_loc2_)
                                             {
                                                §§goto(addr217);
                                             }
                                          }
                                          §§goto(addr157);
                                       }
                                       else
                                       {
                                          §§push((this._data as BlueprintVo).specialHighlighting);
                                          if(!_loc2_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc3_)
                                                {
                                                }
                                             }
                                             else
                                             {
                                                setStyle("skinClass",GridItemNormalSkin);
                                                if(_loc2_)
                                                {
                                                }
                                             }
                                             §§goto(addr157);
                                          }
                                       }
                                       §§goto(addr251);
                                    }
                                 }
                                 §§goto(addr144);
                              }
                              else
                              {
                                 §§push(this._data is MixedItemTypesVo);
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           if(§§pop())
                           {
                              if(!_loc2_)
                              {
                                 §§push((this._data as MixedItemTypesVo).type);
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§push(MixedItemTypesVo.PLAYFIELDITEM);
                                    if(!_loc2_)
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc2_ && _loc3_)
                                          {
                                          }
                                          §§goto(addr217);
                                       }
                                       else
                                       {
                                          §§push((this._data as MixedItemTypesVo).type);
                                       }
                                    }
                                    addr232:
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc3_ || Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr232);
                                 §§push(MixedItemTypesVo.GOOD);
                              }
                           }
                           addr251:
                           invalidateProperties();
                           §§goto(addr253);
                        }
                     }
                  }
                  §§push((this._data as MixedItemTypesVo).specialHighlighting);
               }
               §§goto(addr253);
            }
            if(§§pop())
            {
               if(_loc3_ || _loc2_)
               {
                  setStyle("skinClass",GridItemPremiumSkin);
                  if(!_loc2_)
                  {
                     §§goto(addr210);
                  }
               }
               §§goto(addr251);
            }
            else
            {
               setStyle("skinClass",GridItemNormalSkin);
               if(_loc2_)
               {
               }
               §§goto(addr253);
            }
         }
         setStyle("skinClass",GridItemGoodSkin);
         if(_loc3_ || _loc2_)
         {
            §§goto(addr251);
         }
         addr253:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:BlueprintVo = null;
         if(_loc3_)
         {
            super.commitProperties();
            if(!_loc4_)
            {
               §§push(this._isDirty);
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr927);
               }
               §§goto(addr48);
            }
            this._isDirty = false;
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         addr48:
         if(§§pop())
         {
            addr49:
            _loc1_ = this._data as BlueprintVo;
            if(!(_loc4_ && Boolean(_loc1_)))
            {
               §§push(this.image);
               if(!(_loc4_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     addr129:
                     if(_loc3_)
                     {
                        §§push(this.image);
                        if(_loc3_ || _loc3_)
                        {
                           §§pop().dynaLibName = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(_loc1_.configObj);
                           if(_loc3_ || _loc2_)
                           {
                              §§push(this.image);
                           }
                        }
                     }
                     §§push(_loc1_.state);
                     if(_loc3_)
                     {
                        var _loc2_:* = §§pop();
                        if(!(_loc4_ && _loc2_))
                        {
                           §§push(BlueprintVo.STATE_PERMISSION_AVAILABLE);
                           if(!_loc4_)
                           {
                              §§push(_loc2_);
                              if(!_loc4_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc4_)
                                    {
                                    }
                                    addr676:
                                    §§push(1);
                                    if(_loc4_)
                                    {
                                    }
                                    addr741:
                                    switch(§§pop())
                                    {
                                       case 0:
                                       case 1:
                                          §§push(this.currencyIcon);
                                          if(_loc3_)
                                          {
                                             §§push("cc_icon_small");
                                             if(!_loc4_)
                                             {
                                                §§pop().dynaBmpSourceName = §§pop();
                                                if(_loc3_ || Boolean(this))
                                                {
                                                   addr532:
                                                   §§push(this.currencyIcon);
                                                   if(!_loc4_)
                                                   {
                                                      §§push("gui_popups_paperPopup");
                                                      if(_loc4_)
                                                      {
                                                         addr576:
                                                         §§pop().dynaLibName = §§pop();
                                                         if(!(_loc4_ && _loc2_))
                                                         {
                                                            addr584:
                                                            break;
                                                         }
                                                         addr601:
                                                         §§push(this.currencyIcon);
                                                         if(_loc4_)
                                                         {
                                                         }
                                                         break;
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr590:
                                                      §§push("rc_icon_small");
                                                      if(_loc3_)
                                                      {
                                                         addr593:
                                                         §§pop().dynaBmpSourceName = §§pop();
                                                         if(_loc3_ || _loc3_)
                                                         {
                                                            §§goto(addr601);
                                                         }
                                                         break;
                                                      }
                                                   }
                                                   addr606:
                                                   §§pop().dynaLibName = §§pop();
                                                   if(!(_loc4_ && Boolean(this)))
                                                   {
                                                      addr614:
                                                      break;
                                                   }
                                                   §§goto(addr601);
                                                }
                                                else
                                                {
                                                   addr564:
                                                   §§push(this.currencyIcon);
                                                   if(_loc3_)
                                                   {
                                                      addr568:
                                                      §§push("gui_popups_paperPopup");
                                                      if(!(_loc4_ && _loc2_))
                                                      {
                                                         §§goto(addr576);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr593);
                                                      }
                                                   }
                                                }
                                                addr624:
                                                this.currencyIcon.includeInLayout = _loc2_ = false;
                                                addr627:
                                                §§pop().visible = _loc2_;
                                                addr619:
                                                if(!(_loc4_ && _loc2_))
                                                {
                                                   §§goto(addr601);
                                                }
                                                break;
                                                addr619:
                                                addr623:
                                                addr622:
                                                addr621:
                                             }
                                             §§pop().dynaLibName = §§pop();
                                             if(!(_loc4_ && Boolean(this)))
                                             {
                                                addr547:
                                             }
                                             break;
                                          }
                                          addr605:
                                          §§goto(addr606);
                                          §§push("gui_resources_icons");
                                       case 2:
                                          §§push(this.currencyIcon);
                                          if(!_loc4_)
                                          {
                                             §§push("button_icon_build");
                                             if(_loc3_)
                                             {
                                                §§pop().dynaBmpSourceName = §§pop();
                                                if(!(_loc4_ && Boolean(this)))
                                                {
                                                   §§goto(addr564);
                                                }
                                                §§goto(addr614);
                                             }
                                             §§goto(addr593);
                                          }
                                          §§goto(addr619);
                                       case 3:
                                          §§push(this.currencyIcon);
                                          if(!_loc4_)
                                          {
                                             §§goto(addr590);
                                          }
                                          §§goto(addr605);
                                       case 4:
                                       default:
                                          §§goto(addr619);
                                          §§push(this.currencyIcon);
                                    }
                                    addr742:
                                    addr740:
                                 }
                                 else
                                 {
                                    §§push(BlueprintVo.STATE_DOESNT_NEED_PERMISSION);
                                    if(!(_loc4_ && _loc2_))
                                    {
                                       §§push(_loc2_);
                                       if(_loc3_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc3_ || Boolean(this))
                                             {
                                                §§push(1);
                                                if(_loc4_)
                                                {
                                                   addr315:
                                                }
                                                addr322:
                                                if(!(_loc4_ && _loc2_))
                                                {
                                                   switch(§§pop())
                                                   {
                                                      case 0:
                                                      case 1:
                                                         this.itemLabel.text = LocaUtils.getThousendSeperatedNumber(Math.abs(this._data.price));
                                                         if(!_loc4_)
                                                         {
                                                            addr360:
                                                            §§push(this.newIcon);
                                                            if(_loc3_)
                                                            {
                                                               addr469:
                                                               if(§§pop())
                                                               {
                                                                  if(!(_loc4_ && _loc3_))
                                                                  {
                                                                     this._showNewIcon = _loc1_.isItemNew;
                                                                     if(_loc4_)
                                                                     {
                                                                     }
                                                                     §§goto(addr614);
                                                                  }
                                                                  addr378:
                                                                  if(_loc1_.isItemNew == true)
                                                                  {
                                                                     if(!_loc4_)
                                                                     {
                                                                        §§push(this.newIcon);
                                                                        if(_loc3_ || Boolean(_loc1_))
                                                                        {
                                                                        }
                                                                        addr451:
                                                                        §§pop().includeInLayout = _loc2_ = false;
                                                                        addr461:
                                                                        §§pop().visible = _loc2_;
                                                                        if(_loc3_ || _loc3_)
                                                                        {
                                                                        }
                                                                        §§goto(addr584);
                                                                        addr448:
                                                                        addr450:
                                                                        addr449:
                                                                     }
                                                                     §§goto(addr564);
                                                                  }
                                                                  else
                                                                  {
                                                                     §§push(this.newIcon);
                                                                  }
                                                                  §§goto(addr448);
                                                                  §§push(this.newIcon);
                                                               }
                                                               §§push(this.currencyIcon);
                                                               if(_loc3_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc3_)
                                                                     {
                                                                        §§push(this.currencyIcon);
                                                                        if(!(_loc4_ && Boolean(_loc1_)))
                                                                        {
                                                                           §§push(this.currencyIcon);
                                                                           if(!(_loc4_ && _loc2_))
                                                                           {
                                                                              §§push(true);
                                                                              if(!_loc4_)
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(!_loc4_)
                                                                                 {
                                                                                    _loc2_ = §§pop();
                                                                                    if(_loc3_)
                                                                                    {
                                                                                       §§pop().includeInLayout = §§pop();
                                                                                       if(_loc3_)
                                                                                       {
                                                                                          §§push(_loc2_);
                                                                                          if(_loc3_)
                                                                                          {
                                                                                             if(_loc3_)
                                                                                             {
                                                                                                §§pop().visible = §§pop();
                                                                                                if(_loc3_)
                                                                                                {
                                                                                                   §§push(_loc1_.state);
                                                                                                   addr515:
                                                                                                }
                                                                                                §§goto(addr532);
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr627);
                                                                                    }
                                                                                    §§goto(addr624);
                                                                                 }
                                                                                 §§goto(addr623);
                                                                              }
                                                                              §§goto(addr622);
                                                                           }
                                                                           §§goto(addr621);
                                                                        }
                                                                        §§goto(addr568);
                                                                     }
                                                                  }
                                                                  break;
                                                               }
                                                               §§goto(addr605);
                                                            }
                                                            addr338:
                                                            §§push(this.newIcon);
                                                            if(_loc3_ || Boolean(this))
                                                            {
                                                               §§push(true);
                                                               if(!_loc4_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(!_loc4_)
                                                                  {
                                                                     _loc2_ = §§pop();
                                                                     if(_loc3_ || Boolean(_loc1_))
                                                                     {
                                                                        §§pop().includeInLayout = §§pop();
                                                                        if(!(_loc4_ && _loc3_))
                                                                        {
                                                                           §§push(_loc2_);
                                                                           if(!_loc4_)
                                                                           {
                                                                              if(!(_loc4_ && Boolean(this)))
                                                                              {
                                                                                 §§pop().visible = §§pop();
                                                                                 if(!(_loc4_ && _loc2_))
                                                                                 {
                                                                                    §§goto(addr469);
                                                                                 }
                                                                                 §§goto(addr601);
                                                                              }
                                                                              §§goto(addr584);
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr461);
                                                                  }
                                                                  §§goto(addr451);
                                                               }
                                                               §§goto(addr450);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr451);
                                                            }
                                                            addr338:
                                                         }
                                                         §§goto(addr547);
                                                      case 2:
                                                         this.itemLabel.text = LocaUtils.getThousendSeperatedNumber(Math.abs(this._data.price));
                                                         if(!(_loc4_ && Boolean(this)))
                                                         {
                                                            §§goto(addr338);
                                                         }
                                                         §§goto(addr515);
                                                      case 3:
                                                         this.itemLabel.text = LocaUtils.getString("rcl.booklayer.architect.cards","rcl.booklayer.architect.cards.place");
                                                         if(_loc3_ || _loc3_)
                                                         {
                                                            §§goto(addr338);
                                                         }
                                                         §§goto(addr378);
                                                      case 4:
                                                      default:
                                                         this.itemLabel.text = "";
                                                         if(!(_loc4_ && _loc3_))
                                                         {
                                                            §§goto(addr338);
                                                         }
                                                         §§goto(addr601);
                                                   }
                                                   §§goto(addr742);
                                                }
                                                §§goto(addr741);
                                             }
                                             else
                                             {
                                                addr307:
                                                §§push(4);
                                                if(_loc3_ || Boolean(_loc1_))
                                                {
                                                   §§goto(addr315);
                                                }
                                             }
                                             §§goto(addr740);
                                          }
                                          else
                                          {
                                             §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
                                             if(_loc3_ || Boolean(this))
                                             {
                                             }
                                             addr277:
                                             §§push(_loc2_);
                                             if(_loc3_)
                                             {
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc3_ || Boolean(this))
                                                   {
                                                      §§push(3);
                                                      if(!_loc4_)
                                                      {
                                                         §§goto(addr322);
                                                      }
                                                      addr655:
                                                      §§goto(addr741);
                                                   }
                                                   addr652:
                                                   §§push(0);
                                                   if(_loc3_)
                                                   {
                                                      §§goto(addr655);
                                                   }
                                                   else
                                                   {
                                                      addr727:
                                                   }
                                                   §§goto(addr741);
                                                }
                                                else
                                                {
                                                   §§push(BlueprintVo.STATE_NOT_AVAILABLE);
                                                   if(!_loc4_)
                                                   {
                                                      §§push(_loc2_);
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      addr721:
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(!_loc4_)
                                                         {
                                                            §§push(3);
                                                            if(!_loc4_)
                                                            {
                                                               §§goto(addr727);
                                                            }
                                                            else
                                                            {
                                                               addr735:
                                                            }
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr730:
                                                         if(BlueprintVo.STATE_NOT_AVAILABLE !== _loc2_)
                                                         {
                                                            §§push(5);
                                                         }
                                                      }
                                                      §§goto(addr741);
                                                      §§goto(addr741);
                                                   }
                                                }
                                                addr665:
                                                §§push(_loc2_);
                                                if(_loc3_)
                                                {
                                                }
                                                §§goto(addr721);
                                             }
                                          }
                                          addr668:
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc4_ && Boolean(_loc1_)))
                                             {
                                                §§goto(addr676);
                                             }
                                             else
                                             {
                                                addr705:
                                                §§push(2);
                                                if(_loc3_)
                                                {
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                             if(_loc3_ || Boolean(_loc1_))
                                             {
                                             }
                                             §§goto(addr730);
                                          }
                                          §§goto(addr676);
                                       }
                                       addr266:
                                       if(§§pop() === §§pop())
                                       {
                                          if(!_loc4_)
                                          {
                                             §§push(2);
                                             if(_loc3_)
                                             {
                                                §§goto(addr322);
                                             }
                                             §§goto(addr655);
                                          }
                                          §§goto(addr676);
                                       }
                                       else
                                       {
                                          §§push(BlueprintVo.STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                          if(!_loc4_)
                                          {
                                             §§goto(addr277);
                                          }
                                       }
                                       §§push(_loc2_);
                                       if(_loc3_)
                                       {
                                          §§goto(addr721);
                                       }
                                       §§goto(addr730);
                                    }
                                    §§push(_loc2_);
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§goto(addr266);
                                    }
                                 }
                                 addr697:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§goto(addr705);
                                    }
                                    §§goto(addr676);
                                 }
                                 else
                                 {
                                    §§push(BlueprintVo.STATE_BUY_MORE_WITH_RC);
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§goto(addr266);
                                    }
                                    §§goto(addr730);
                                 }
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr307);
                                 }
                                 §§goto(addr676);
                              }
                              else
                              {
                                 §§push(5);
                                 if(!_loc4_)
                                 {
                                    §§goto(addr322);
                                 }
                              }
                              §§goto(addr735);
                           }
                           addr689:
                           §§push(_loc2_);
                           if(_loc3_ || _loc2_)
                           {
                              §§goto(addr697);
                           }
                           §§goto(addr721);
                        }
                        §§push(0);
                        if(_loc3_ || _loc3_)
                        {
                        }
                        §§goto(addr322);
                     }
                     _loc2_ = §§pop();
                     if(_loc3_)
                     {
                        §§push(BlueprintVo.STATE_DOESNT_NEED_PERMISSION);
                        if(!_loc4_)
                        {
                           §§push(_loc2_);
                           if(!_loc4_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_)
                                 {
                                    §§goto(addr652);
                                 }
                                 else
                                 {
                                    §§goto(addr705);
                                 }
                              }
                              else
                              {
                                 §§push(BlueprintVo.STATE_PERMISSION_AVAILABLE);
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§goto(addr665);
                                 }
                                 §§goto(addr730);
                              }
                              §§goto(addr676);
                           }
                           §§goto(addr668);
                        }
                        §§goto(addr689);
                     }
                     §§goto(addr721);
                  }
                  addr116:
                  if(!_loc1_.locked)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr129);
                  }
                  else if(this.itemLabel)
                  {
                     if(_loc3_)
                     {
                        this.itemLabel.text = Math.abs(this._data.unlockLvl).toString();
                        if(_loc4_ && Boolean(_loc1_))
                        {
                        }
                        §§goto(addr469);
                     }
                     §§goto(addr378);
                  }
                  §§goto(addr360);
               }
               §§push("FieldItem_");
               if(_loc3_)
               {
                  §§push(§§pop() + _loc1_.configObj.gfxId);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr113:
                  §§pop().dynaBmpSourceName = §§pop();
                  if(!_loc4_)
                  {
                     §§goto(addr116);
                  }
               }
               §§goto(addr113);
               §§push(§§pop() + "_small");
            }
            if(this.itemLabel)
            {
               §§goto(addr129);
            }
            §§goto(addr360);
         }
         else if(this._data is MixedItemTypesVo)
         {
            if(_loc3_)
            {
               §§push((this._data as MixedItemTypesVo).type);
               if(!(_loc4_ && _loc2_))
               {
                  §§push(MixedItemTypesVo.PLAYFIELDITEM);
                  if(_loc3_ || Boolean(this))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§push(this.image);
                           if(_loc3_ || _loc2_)
                           {
                              if(§§pop())
                              {
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                    addr926:
                                    §§push(this.image);
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§pop().dynaLibName = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO((this._data as MixedItemTypesVo).configItem);
                                       if(_loc3_ || _loc3_)
                                       {
                                       }
                                       addr894:
                                       §§push(this.image);
                                       §§push("ressource_");
                                       if(_loc3_ || _loc3_)
                                       {
                                          addr916:
                                          §§push(§§pop() + (this._data as MixedItemTypesVo).gfxId);
                                          if(_loc3_ || Boolean(_loc1_))
                                          {
                                             addr925:
                                             §§push(§§pop() + "_medium");
                                          }
                                       }
                                    }
                                    §§pop().dynaBmpSourceName = §§pop();
                                 }
                              }
                           }
                           addr883:
                           §§push("gui_resources_icons");
                           if(!_loc4_)
                           {
                              §§pop().dynaLibName = §§pop();
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 §§goto(addr894);
                              }
                           }
                           §§goto(addr926);
                        }
                        §§push(this.image);
                        if(!_loc4_)
                        {
                           §§push("FieldItem_");
                           if(_loc3_)
                           {
                              §§push((this._data as MixedItemTypesVo).gfxId);
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!_loc4_)
                                 {
                                    §§push("_small");
                                    if(!_loc4_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(_loc3_)
                                       {
                                          §§pop().dynaBmpSourceName = §§pop();
                                          if(!_loc3_)
                                          {
                                             §§goto(addr894);
                                          }
                                       }
                                    }
                                 }
                                 §§goto(addr925);
                              }
                           }
                           §§goto(addr916);
                        }
                        §§goto(addr894);
                     }
                     else
                     {
                        §§push((this._data as MixedItemTypesVo).type);
                     }
                  }
                  addr859:
                  if(§§pop() == §§pop())
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§push(this.image);
                        if(_loc3_)
                        {
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                              }
                           }
                        }
                        §§goto(addr894);
                     }
                     §§push(this.image);
                     if(!(_loc4_ && _loc3_))
                     {
                        §§goto(addr883);
                     }
                     §§goto(addr894);
                  }
               }
               §§goto(addr859);
               §§push(MixedItemTypesVo.GOOD);
            }
         }
         addr927:
         this._data is BlueprintVo;
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:BlueprintVo = null;
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            super.partAdded(param1,param2);
            if(!_loc5_)
            {
               if(param2 == this.costGroup)
               {
                  if(_loc6_)
                  {
                     §§push(this._showPrice);
                     if(_loc6_ || Boolean(param1))
                     {
                        if(§§pop())
                        {
                           if(_loc6_ || Boolean(_loc3_))
                           {
                           }
                           addr106:
                           §§push(this.infoIcon);
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              §§push(true);
                              if(_loc6_)
                              {
                                 §§pop().includeInLayout = §§pop();
                                 if(_loc6_)
                                 {
                                 }
                                 addr296:
                                 this.stickyTape.includeInLayout = this.stickyTape.visible = this._showStickyTape;
                                 §§goto(addr308);
                              }
                           }
                           else
                           {
                              addr153:
                              §§push(false);
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 §§goto(addr161);
                              }
                           }
                           §§pop().visible = §§pop();
                           if(_loc6_ || Boolean(param1))
                           {
                           }
                           addr181:
                           §§push(this._data is BlueprintVo);
                        }
                        else
                        {
                           this.costGroup.includeInLayout = true;
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              this.costGroup.visible = true;
                              if(!(_loc5_ && Boolean(param1)))
                              {
                                 addr88:
                                 if(param2 == this.infoIcon)
                                 {
                                    if(_loc5_)
                                    {
                                    }
                                    addr141:
                                 }
                              }
                           }
                        }
                        §§push(this.infoIcon);
                        if(_loc6_)
                        {
                           §§push(true);
                           if(_loc6_ || Boolean(param2))
                           {
                              §§pop().visible = §§pop();
                              if(!(_loc5_ && Boolean(_loc3_)))
                              {
                                 §§goto(addr141);
                              }
                           }
                           else
                           {
                              addr161:
                              §§pop().includeInLayout = §§pop();
                              if(!_loc5_)
                              {
                                 addr166:
                                 §§push(this.infoIcon);
                                 §§push(false);
                              }
                              §§goto(addr308);
                           }
                           §§goto(addr308);
                        }
                        §§goto(addr166);
                     }
                     addr185:
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                           _loc3_ = this._data as BlueprintVo;
                           if(_loc6_)
                           {
                              if(_loc3_.isItemNew == true)
                              {
                                 if(_loc6_)
                                 {
                                    addr271:
                                    §§push(this.newIcon);
                                    if(_loc6_ || Boolean(this))
                                    {
                                       §§push(this.newIcon);
                                       if(_loc6_ || Boolean(param2))
                                       {
                                          §§push(true);
                                          if(_loc6_ || Boolean(param2))
                                          {
                                             addr274:
                                             §§push(§§pop());
                                             if(_loc6_ || Boolean(param2))
                                             {
                                                var _loc4_:* = §§pop();
                                                if(_loc6_ || Boolean(param2))
                                                {
                                                   §§pop().includeInLayout = §§pop();
                                                   if(_loc6_)
                                                   {
                                                      §§push(_loc4_);
                                                      if(_loc6_ || Boolean(param1))
                                                      {
                                                         if(!(_loc5_ && Boolean(this)))
                                                         {
                                                            §§pop().visible = §§pop();
                                                            if(_loc5_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                      addr277:
                                                      §§pop().visible = §§pop();
                                                   }
                                                   addr276:
                                                   §§goto(addr277);
                                                }
                                                addr275:
                                                §§goto(addr276);
                                                §§push(_loc4_);
                                             }
                                             §§pop().includeInLayout = §§pop();
                                             §§goto(addr275);
                                          }
                                          addr273:
                                          _loc4_ = §§pop();
                                          §§goto(addr274);
                                       }
                                       addr272:
                                       §§goto(addr273);
                                       §§push(§§pop());
                                    }
                                    §§goto(addr272);
                                    §§push(false);
                                 }
                              }
                              else
                              {
                                 §§push(this.newIcon);
                              }
                              §§goto(addr271);
                              §§push(this.newIcon);
                           }
                        }
                        addr308:
                        return;
                     }
                  }
                  addr175:
                  if(param2 == this.newIcon)
                  {
                     if(_loc6_)
                     {
                        §§goto(addr181);
                     }
                     §§goto(addr296);
                  }
               }
               if(param2 == this.stickyTape)
               {
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§goto(addr296);
                  }
               }
               §§goto(addr296);
            }
            §§push(this._showInfoIcon);
            if(_loc6_)
            {
               if(§§pop())
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§goto(addr106);
                  }
                  §§goto(addr166);
               }
               else
               {
                  §§push(this.infoIcon);
                  if(_loc6_)
                  {
                     §§goto(addr153);
                  }
               }
               §§goto(addr166);
            }
            §§goto(addr185);
         }
         this.costGroup.includeInLayout = true;
         if(_loc6_)
         {
            this.costGroup.visible = true;
            if(_loc6_)
            {
               §§goto(addr88);
            }
            §§goto(addr175);
         }
         §§goto(addr106);
      }
      
      public function set itemIndex(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this._itemIndex != param1)
            {
               if(_loc3_)
               {
                  this._itemIndex = param1;
                  if(!(_loc2_ && _loc2_))
                  {
                     invalidateProperties();
                  }
               }
            }
         }
      }
      
      public function get showPrice() : Boolean
      {
         return this._showPrice;
      }
      
      public function set showPrice(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._showPrice = param1;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr40);
         }
         invalidateProperties();
         addr40:
      }
      
      public function get showInfoIcon() : Boolean
      {
         return this._showInfoIcon;
      }
      
      public function set showInfoIcon(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._showInfoIcon = param1;
            if(_loc3_)
            {
            }
            §§goto(addr23);
         }
         invalidateProperties();
         addr23:
      }
      
      public function get showStickyTape() : Boolean
      {
         return this._showStickyTape;
      }
      
      public function set showStickyTape(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._showStickyTape = param1;
         }
      }
      
      public function get showNewIcon() : Boolean
      {
         return this._showNewIcon;
      }
      
      public function set showNewIcon(param1:Boolean) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            this._showNewIcon = param1;
            if(_loc3_ || _loc3_)
            {
               §§push(this.newIcon);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr53:
               §§pop().visible = this.newIcon.includeInLayout = param1;
            }
            return;
         }
         §§goto(addr53);
         §§push(this.newIcon);
      }
   }
}

