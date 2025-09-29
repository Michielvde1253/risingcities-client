package net.bigpoint.cityrama.view.friendBook.ui.components
{
   import net.bigpoint.cityrama.model.friends.vo.FriendVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.friendBook.ui.skins.GridItemFriendBookEmptySkin;
   import net.bigpoint.cityrama.view.friendBook.ui.skins.GridItemFriendBookNormalOwn;
   import net.bigpoint.cityrama.view.friendBook.ui.skins.GridItemFriendBookNormalSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.RichText;
   import spark.components.supportClasses.ButtonBase;
   
   public class GridItemFriendBookComponent extends ButtonBase
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _skinParts = {
            "image":true,
            "infoIcon":false,
            "costGroup":false,
            "iconDisplay":false,
            "friendLevelStarComponent":false,
            "itemLabel":false,
            "labelDisplay":false,
            "backgroundPrint":false,
            "newIcon":false
         };
      }
      
      private var _itemIndex:int;
      
      private var _data:FriendVo;
      
      private var _isDirty:Boolean;
      
      public var image:BriskImageDynaLib;
      
      public var backgroundPrint:BriskImageDynaLib;
      
      public var itemLabel:RichText;
      
      public var costGroup:Group;
      
      public var infoIcon:BriskImageDynaLib;
      
      public var newIcon:BriskImageDynaLib;
      
      public var friendLevelStarComponent:FriendLevelStarComponent;
      
      public function GridItemFriendBookComponent()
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
      
      public function set data(param1:FriendVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(RandomUtilities.isUnEqual(param1,this._data));
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     this._isDirty = true;
                     if(!(_loc3_ && _loc3_))
                     {
                        this._data = param1;
                        addr97:
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push(this._data);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(§§pop().isEmpty);
                              if(!_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc2_ || Boolean(param1))
                                    {
                                       setStyle("skinClass",GridItemFriendBookEmptySkin);
                                       if(!_loc2_)
                                       {
                                          addr108:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(this._data);
                                 }
                              }
                           }
                           §§push(§§pop().isMe);
                        }
                        setStyle("skinClass",GridItemFriendBookNormalOwn);
                        if(_loc2_ || Boolean(param1))
                        {
                           §§goto(addr108);
                        }
                     }
                  }
               }
               §§goto(addr117);
            }
            if(§§pop())
            {
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr97);
               }
            }
            else
            {
               setStyle("skinClass",GridItemFriendBookNormalSkin);
               if(_loc2_)
               {
               }
            }
            §§goto(addr117);
         }
         invalidateProperties();
         addr117:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.commitProperties();
            if(!(_loc2_ && _loc2_))
            {
               §§push(this._isDirty);
               if(!(_loc2_ && Boolean(this)))
               {
                  addr192:
                  §§push(§§pop());
                  if(_loc3_ || _loc2_)
                  {
                     §§push(§§pop());
                     if(!_loc2_)
                     {
                        if(§§pop())
                        {
                           if(_loc3_ || Boolean(this))
                           {
                              §§pop();
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(this._data);
                                 if(_loc3_)
                                 {
                                    §§push(§§pop());
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr264);
                                 }
                                 addr85:
                                 §§push(§§pop());
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§push(§§pop());
                                    if(_loc3_)
                                    {
                                       if(§§pop())
                                       {
                                          if(!_loc2_)
                                          {
                                             §§pop();
                                             addr252:
                                             if(!(_loc2_ && _loc3_))
                                             {
                                                §§push(this._data);
                                                if(_loc3_ || _loc3_)
                                                {
                                                   addr116:
                                                   §§push(§§pop().isEmpty);
                                                   if(_loc3_)
                                                   {
                                                   }
                                                }
                                                addr191:
                                                §§push(§§pop().isItemNew);
                                             }
                                             §§goto(addr264);
                                          }
                                       }
                                       §§goto(addr264);
                                    }
                                 }
                              }
                              addr76:
                              §§push(this._data);
                              if(_loc3_ || Boolean(this))
                              {
                                 §§goto(addr85);
                              }
                              §§goto(addr116);
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              this._isDirty = false;
                              if(!_loc2_)
                              {
                                 §§goto(addr76);
                              }
                              §§goto(addr163);
                           }
                        }
                        §§goto(addr264);
                     }
                     addr193:
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc2_ && _loc1_))
                        {
                           addr257:
                           §§push(this.newIcon);
                           if(_loc3_ || Boolean(this))
                           {
                              addr210:
                              §§push(this.newIcon);
                              if(!_loc2_)
                              {
                                 §§push(true);
                                 if(!_loc2_)
                                 {
                                    addr260:
                                    §§push(§§pop());
                                    if(_loc3_)
                                    {
                                       var _loc1_:* = §§pop();
                                       if(!_loc2_)
                                       {
                                          §§pop().includeInLayout = §§pop();
                                          if(_loc3_)
                                          {
                                             §§push(_loc1_);
                                             if(!(_loc2_ && _loc2_))
                                             {
                                                if(_loc3_)
                                                {
                                                   §§pop().visible = §§pop();
                                                   if(_loc2_ && _loc2_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr264);
                                             }
                                             §§goto(addr263);
                                          }
                                          §§goto(addr262);
                                       }
                                       addr261:
                                       addr262:
                                       addr263:
                                       §§pop().visible = §§pop();
                                       addr264:
                                       if(§§pop())
                                       {
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             this.itemLabel.text = this._data.name;
                                             if(!_loc2_)
                                             {
                                                §§push(this.friendLevelStarComponent);
                                                if(!_loc2_)
                                                {
                                                   §§pop().levelLabel.text = String(this._data.lvl);
                                                   if(_loc2_ && Boolean(this))
                                                   {
                                                   }
                                                }
                                                addr165:
                                                §§pop().toolTip = LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.level");
                                                if(_loc2_)
                                                {
                                                }
                                             }
                                             addr163:
                                             §§goto(addr165);
                                             §§push(this.friendLevelStarComponent);
                                          }
                                       }
                                       return;
                                       §§push(_loc1_);
                                    }
                                    §§pop().includeInLayout = §§pop();
                                    §§goto(addr261);
                                 }
                                 addr259:
                                 _loc1_ = §§pop();
                                 §§goto(addr260);
                              }
                              addr258:
                              §§goto(addr259);
                              §§push(§§pop());
                           }
                           §§goto(addr258);
                           §§push(false);
                        }
                        §§goto(addr252);
                     }
                     else
                     {
                        §§push(this.newIcon);
                     }
                     §§goto(addr257);
                     §§push(this.newIcon);
                  }
                  §§goto(addr193);
                  §§push(true);
               }
               §§push(!§§pop());
               if(_loc3_)
               {
                  §§goto(addr264);
               }
               §§goto(addr192);
            }
            addr189:
            §§goto(addr191);
            §§push(this._data);
         }
         §§push(this.newIcon);
         if(_loc3_ || Boolean(this))
         {
            if(§§pop())
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr189);
               }
               §§goto(addr252);
            }
            §§goto(addr264);
         }
         §§goto(addr210);
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param2)))
         {
            super.partAdded(param1,param2);
         }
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
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr29);
         }
         invalidateProperties();
         addr29:
      }
   }
}

