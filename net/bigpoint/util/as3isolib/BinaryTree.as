package net.bigpoint.util.as3isolib
{
   import as3isolib.bounds.IBounds;
   import as3isolib.events.IsoEvent;
   import as3isolib.geom.Pt;
   import flash.display.Sprite;
   import flash.utils.getTimer;
   
   public class BinaryTree
   {
      private static var pool:Vector.<BinaryTree>;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         pool = new Vector.<BinaryTree>();
      }
      
      private var _sortedIsoGroup:SortedIsoGroup;
      
      private var _nodeStack:Vector.<BinaryTree>;
      
      private var _value:ISortable;
      
      private var _root:BinaryTree;
      
      private var _parent:BinaryTree;
      
      private var _behind:BinaryTree;
      
      private var _front:BinaryTree;
      
      public function BinaryTree(param1:SortedIsoGroup = null, param2:BinaryTree = null, param3:BinaryTree = null)
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            super();
            if(!(_loc4_ && Boolean(param1)))
            {
               this._parent = param2;
               if(_loc5_ || Boolean(this))
               {
                  this._root = param3;
                  if(_loc5_ || Boolean(param3))
                  {
                     if(!this._root)
                     {
                        if(_loc5_)
                        {
                        }
                     }
                  }
                  §§goto(addr72);
               }
               §§goto(addr69);
            }
         }
         this._root = this;
         if(!_loc4_)
         {
            addr69:
            this._sortedIsoGroup = param1;
            §§goto(addr72);
         }
         addr72:
      }
      
      private static function retrieveNode() : BinaryTree
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(pool.length > 0)
            {
               if(_loc1_ || BinaryTree)
               {
               }
            }
            return new BinaryTree();
         }
         return pool.shift();
      }
      
      private static function isInFront(param1:IBounds, param2:IBounds) : Boolean
      {
         var _loc12_:Boolean = false;
         var _loc13_:Boolean = true;
         var _loc6_:Pt = null;
         var _loc7_:Pt = null;
         §§push(param1.width);
         if(!(_loc12_ && BinaryTree))
         {
            §§push(§§pop() + param2.width);
            if(_loc13_)
            {
               §§push(§§pop() / 2);
               if(!(_loc12_ && Boolean(param1)))
               {
                  §§push(§§pop());
               }
            }
         }
         var _loc3_:* = §§pop();
         §§push(param1.width);
         if(!_loc12_)
         {
            §§push(§§pop() - param2.width);
            if(_loc13_ || _loc3_)
            {
               §§push(§§pop() / 2);
               if(_loc13_ || Boolean(param2))
               {
                  §§push(§§pop());
               }
            }
         }
         var _loc4_:* = §§pop();
         §§push(param1.length);
         if(_loc13_ || BinaryTree)
         {
            §§push(§§pop() + param2.length);
            if(_loc13_ || Boolean(param2))
            {
               §§push(§§pop() / 2);
               if(_loc13_)
               {
                  §§push(§§pop());
               }
            }
         }
         var _loc5_:* = §§pop();
         _loc6_ = param1.centerPt;
         _loc7_ = param2.centerPt;
         §§push(_loc7_.x - _loc6_.x);
         if(_loc13_ || Boolean(param2))
         {
            §§push(§§pop());
         }
         var _loc8_:* = §§pop();
         §§push(_loc7_.y - _loc6_.y);
         if(!(_loc12_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc9_:* = §§pop();
         if(!_loc12_)
         {
            §§push(_loc8_);
            if(!(_loc12_ && BinaryTree))
            {
               §§push(_loc3_);
               if(_loc13_)
               {
                  §§push(-§§pop());
                  if(!(_loc12_ && Boolean(param2)))
                  {
                     if(§§pop() <= §§pop())
                     {
                        if(!(_loc12_ && BinaryTree))
                        {
                           §§push(true);
                           if(!_loc12_)
                           {
                              return §§pop();
                           }
                        }
                        else
                        {
                           addr309:
                           §§push(_loc8_);
                           if(_loc13_ || BinaryTree)
                           {
                              §§push(_loc4_);
                              if(_loc13_ || Boolean(param2))
                              {
                              }
                              addr255:
                              §§push(-§§pop());
                              if(_loc13_ || Boolean(param1))
                              {
                                 addr263:
                                 if(§§pop() <= §§pop())
                                 {
                                    if(_loc13_ || BinaryTree)
                                    {
                                       §§push(true);
                                       if(_loc13_)
                                       {
                                          return §§pop();
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(_loc9_);
                                    if(_loc12_)
                                    {
                                    }
                                 }
                                 addr320:
                                 var _loc10_:Number = §§pop();
                                 addr319:
                                 §§push(param1.back);
                                 if(!_loc12_)
                                 {
                                    §§push(param1.front);
                                    if(_loc13_)
                                    {
                                       §§push(§§pop() - §§pop());
                                       if(_loc13_ || Boolean(param2))
                                       {
                                       }
                                       addr358:
                                       var _loc11_:* = §§pop();
                                       if(_loc13_)
                                       {
                                          addr425:
                                          §§push(_loc8_);
                                          if(_loc13_ || Boolean(param1))
                                          {
                                             §§push(0);
                                             if(_loc13_)
                                             {
                                                §§push(§§pop() < §§pop());
                                                if(_loc13_ || _loc3_)
                                                {
                                                   if(!§§pop())
                                                   {
                                                      §§push(_loc8_);
                                                      if(_loc13_)
                                                      {
                                                         addr466:
                                                         §§push(_loc11_);
                                                         if(!(_loc12_ && BinaryTree))
                                                         {
                                                            addr443:
                                                            §§push(§§pop() * §§pop());
                                                            if(_loc13_ || BinaryTree)
                                                            {
                                                            }
                                                            addr477:
                                                            §§push(0);
                                                         }
                                                         §§push(_loc10_);
                                                         if(!(_loc12_ && _loc3_))
                                                         {
                                                            addr474:
                                                            §§push(-§§pop());
                                                         }
                                                         §§goto(addr477);
                                                         §§push(§§pop() + §§pop() * §§pop());
                                                      }
                                                   }
                                                   §§push(_loc9_);
                                                   if(_loc12_ && _loc3_)
                                                   {
                                                   }
                                                   §§goto(addr466);
                                                }
                                                §§goto(addr479);
                                             }
                                             addr478:
                                             addr479:
                                             return §§pop();
                                             §§push(§§pop() > §§pop());
                                          }
                                          §§push(0);
                                          if(!_loc12_)
                                          {
                                             §§push(§§pop() >= §§pop());
                                             if(_loc12_)
                                             {
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr478);
                                          }
                                          §§goto(addr479);
                                       }
                                       §§push(_loc8_);
                                       if(_loc13_)
                                       {
                                          §§push(_loc11_);
                                          if(!(_loc12_ && Boolean(param2)))
                                          {
                                             §§push(§§pop() * §§pop());
                                             if(_loc13_ || _loc3_)
                                             {
                                                §§push(_loc9_);
                                                if(_loc13_ || BinaryTree)
                                                {
                                                }
                                                §§goto(addr443);
                                             }
                                          }
                                          §§push(_loc10_);
                                          if(_loc13_)
                                          {
                                             §§push(-§§pop());
                                             if(_loc13_)
                                             {
                                             }
                                             §§goto(addr474);
                                          }
                                          §§push(§§pop() * §§pop());
                                          if(_loc13_)
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(!(_loc12_ && BinaryTree))
                                             {
                                                §§goto(addr425);
                                             }
                                             §§goto(addr478);
                                          }
                                       }
                                       §§goto(addr466);
                                    }
                                    addr349:
                                    §§push(§§pop() + §§pop());
                                    if(!(_loc12_ && _loc3_))
                                    {
                                       §§push(§§pop());
                                    }
                                    §§goto(addr358);
                                 }
                                 §§push(param2.back);
                                 if(!(_loc12_ && Boolean(param2)))
                                 {
                                    §§push(§§pop() - param2.front);
                                 }
                                 §§goto(addr349);
                              }
                              if(§§pop() >= §§pop())
                              {
                                 if(!(_loc12_ && _loc3_))
                                 {
                                    addr291:
                                    §§push(false);
                                 }
                              }
                           }
                           §§push(param2.right);
                           if(_loc13_)
                           {
                              addr313:
                              §§push(§§pop() - param2.left);
                           }
                           §§push(§§pop() + §§pop());
                           if(_loc13_)
                           {
                              §§goto(addr319);
                           }
                           §§goto(addr320);
                        }
                        §§goto(addr292);
                     }
                     else
                     {
                        §§push(_loc8_);
                        if(!_loc12_)
                        {
                           §§push(_loc3_);
                           if(_loc12_ && Boolean(param2))
                           {
                           }
                           §§goto(addr255);
                        }
                        addr204:
                        §§push(_loc4_);
                        if(_loc13_)
                        {
                           §§push(-§§pop());
                           if(_loc13_)
                           {
                           }
                           addr301:
                           §§push(§§pop() - §§pop());
                           if(!(_loc12_ && Boolean(param2)))
                           {
                              §§goto(addr309);
                           }
                           §§goto(addr320);
                        }
                        if(§§pop() >= §§pop())
                        {
                           if(_loc13_ || _loc3_)
                           {
                              §§goto(addr309);
                           }
                           §§goto(addr291);
                        }
                     }
                     addr293:
                     §§push(param1.right);
                     if(!_loc12_)
                     {
                        §§push(param1.left);
                        if(!_loc12_)
                        {
                           §§goto(addr301);
                        }
                        §§goto(addr313);
                     }
                     §§goto(addr320);
                  }
                  if(§§pop() >= §§pop())
                  {
                     if(_loc13_ || BinaryTree)
                     {
                        §§push(false);
                        if(_loc13_ || Boolean(param1))
                        {
                           return §§pop();
                        }
                     }
                     addr292:
                     return §§pop();
                  }
               }
               if(§§pop() <= §§pop())
               {
                  if(_loc13_ || Boolean(param2))
                  {
                     §§push(_loc9_);
                     if(!_loc12_)
                     {
                        §§push(_loc5_);
                        if(_loc13_)
                        {
                           §§goto(addr255);
                        }
                        §§goto(addr263);
                     }
                  }
                  §§goto(addr291);
               }
               §§goto(addr293);
            }
            §§push(_loc5_);
            if(!_loc12_)
            {
               §§goto(addr255);
            }
            §§goto(addr313);
         }
         §§push(_loc8_);
         if(!(_loc12_ && BinaryTree))
         {
            §§goto(addr204);
         }
         §§goto(addr263);
      }
      
      public function get value() : ISortable
      {
         return this._value;
      }
      
      public function set value(param1:ISortable) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            §§push(this._value);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this._value = param1;
               §§goto(addr76);
            }
            §§pop().node = this;
            addr76:
            if(_loc3_)
            {
               addr65:
               §§push(this._value);
               if(_loc3_)
               {
                  addr69:
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(this._value);
                     }
                  }
               }
            }
            return;
         }
         §§push(this._value);
         if(_loc3_ || _loc2_)
         {
            §§pop().node = null;
            if(!(_loc2_ && Boolean(param1)))
            {
               §§goto(addr60);
            }
            §§goto(addr65);
         }
         §§goto(addr69);
      }
      
      public function get predecessor() : BinaryTree
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this._behind);
            if(_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               §§push(this._behind);
            }
            var _loc1_:BinaryTree = §§pop();
            loop0:
            while(true)
            {
               §§push(_loc1_._front);
               while(§§pop())
               {
                  §§push(_loc1_._front);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     continue loop0;
                  }
               }
               return _loc1_;
               _loc1_ = §§pop();
            }
         }
         return null;
      }
      
      public function get successor() : BinaryTree
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            §§push(this._front);
            if(_loc2_ || _loc3_)
            {
               if(!§§pop())
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§push(this._front);
            }
            var _loc1_:BinaryTree = §§pop();
            loop0:
            while(true)
            {
               §§push(_loc1_._behind);
               while(§§pop())
               {
                  §§push(_loc1_._behind);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     continue loop0;
                  }
               }
               return _loc1_;
               _loc1_ = §§pop();
            }
         }
         return null;
      }
      
      public function get behind() : BinaryTree
      {
         return this._behind;
      }
      
      public function get front() : BinaryTree
      {
         return this._front;
      }
      
      public function get parent() : BinaryTree
      {
         return this._parent;
      }
      
      public function get sortedIsoGroup() : SortedIsoGroup
      {
         return this._sortedIsoGroup;
      }
      
      public function set sortedIsoGroup(param1:SortedIsoGroup) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._sortedIsoGroup = param1;
         }
      }
      
      public function insertValue(param1:ISortable) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param1)))
         {
            if(!param1)
            {
               if(_loc4_)
               {
               }
            }
            var _loc2_:BinaryTree = this;
            var _loc3_:IBounds = param1.isoBounds;
            while(true)
            {
               if(!_loc2_._value)
               {
                  if(_loc5_ && Boolean(param1))
                  {
                  }
                  break;
               }
               if(isInFront(_loc3_,_loc2_._value.isoBounds))
               {
                  if(!_loc5_)
                  {
                     §§push(_loc2_._front);
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        if(!§§pop())
                        {
                           if(!(_loc5_ && Boolean(this)))
                           {
                              _loc2_._front = retrieveNode();
                              if(_loc4_)
                              {
                                 §§push(_loc2_._front);
                                 if(_loc4_)
                                 {
                                    §§pop()._parent = _loc2_;
                                    if(!(_loc5_ && Boolean(_loc3_)))
                                    {
                                       §§push(_loc2_._front);
                                       if(_loc4_ || Boolean(_loc2_))
                                       {
                                          §§pop()._root = this._root;
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                    }
                                 }
                                 addr104:
                                 §§pop()._sortedIsoGroup = this._sortedIsoGroup;
                                 if(_loc5_ && Boolean(_loc3_))
                                 {
                                    addr142:
                                    §§push(_loc2_._behind);
                                    if(_loc4_ || Boolean(param1))
                                    {
                                       §§pop()._parent = _loc2_;
                                       if(!_loc5_)
                                       {
                                          addr155:
                                          §§push(_loc2_._behind);
                                          if(_loc5_ && Boolean(param1))
                                          {
                                          }
                                          _loc2_ = §§pop();
                                          continue;
                                       }
                                    }
                                 }
                              }
                              §§push(_loc2_._front);
                              if(!_loc5_)
                              {
                                 §§goto(addr104);
                              }
                           }
                        }
                        §§push(_loc2_._front);
                     }
                     _loc2_ = §§pop();
                     continue;
                  }
               }
               else
               {
                  §§push(_loc2_._behind);
                  if(_loc4_)
                  {
                     if(!§§pop())
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                           _loc2_._behind = retrieveNode();
                           if(_loc4_ || Boolean(_loc2_))
                           {
                              §§goto(addr142);
                           }
                        }
                        §§goto(addr155);
                     }
                     addr195:
                     §§goto(addr155);
                     §§push(_loc2_._behind);
                  }
               }
               §§pop()._root = this._root;
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(_loc2_._behind);
                  if(_loc4_)
                  {
                     §§pop()._sortedIsoGroup = this._sortedIsoGroup;
                     if(_loc5_ && Boolean(_loc2_))
                     {
                        break;
                     }
                     §§goto(addr195);
                  }
                  §§goto(addr155);
               }
               break;
               _loc2_.value = param1;
               break;
            }
            return;
         }
      }
      
      public function replaceThisNodeWith(param1:BinaryTree) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ISortable = param1._value;
         if(_loc3_)
         {
            this._front = param1._front;
            if(!_loc4_)
            {
               §§push(this._front);
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                     }
                     addr60:
                     this._behind = param1._behind;
                     if(!_loc4_)
                     {
                        addr66:
                        §§push(this._behind);
                        if(!(_loc4_ && _loc3_))
                        {
                           if(§§pop())
                           {
                              addr101:
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(this._behind);
                              }
                              param1.deleteNode();
                              if(!_loc4_)
                              {
                                 this.value = _loc2_;
                              }
                           }
                        }
                        §§pop()._parent = this;
                        if(_loc3_)
                        {
                        }
                     }
                     param1._behind = null;
                     if(!_loc4_)
                     {
                        §§goto(addr101);
                     }
                  }
                  param1._front = null;
                  addr43:
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr60);
                  }
                  §§goto(addr66);
               }
               addr34:
               §§pop()._parent = this;
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr43);
               }
               §§goto(addr101);
            }
            return;
         }
         §§goto(addr34);
         §§push(this._front);
      }
      
      public function deleteNode(param1:uint = 0) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:* = false;
         var _loc3_:BinaryTree = null;
         var _loc4_:ISortable = null;
         if(!(_loc5_ && _loc2_))
         {
            §§push(this._behind);
            if(_loc6_ || _loc2_)
            {
               §§push(§§pop());
               if(_loc6_)
               {
                  if(§§pop())
                  {
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§pop();
                        if(_loc6_ || Boolean(this))
                        {
                           §§push(this._front);
                           if(_loc6_)
                           {
                              §§push(§§pop());
                              if(_loc6_)
                              {
                              }
                           }
                           addr192:
                           if(§§pop())
                           {
                              if(!(_loc5_ && _loc2_))
                              {
                                 this.replaceThisNodeWith(this._front);
                                 if(!_loc5_)
                                 {
                                    return;
                                 }
                              }
                              addr243:
                              this._parent = null;
                              if(_loc6_)
                              {
                                 addr248:
                                 this._root = null;
                              }
                              §§goto(addr251);
                           }
                        }
                        §§goto(addr209);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc6_)
                     {
                        §§push(param1);
                        if(_loc6_)
                        {
                           §§push(0);
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc6_)
                              {
                                 if(§§pop())
                                 {
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       §§push(getTimer() % 2 == 0);
                                       if(_loc5_)
                                       {
                                       }
                                       addr104:
                                       §§push(§§pop());
                                       if(_loc6_ || Boolean(param1))
                                       {
                                          _loc2_ = §§pop();
                                          §§goto(addr182);
                                       }
                                    }
                                    addr235:
                                    this._parent.clean();
                                    addr233:
                                    if(!(_loc5_ && Boolean(param1)))
                                    {
                                       §§goto(addr243);
                                    }
                                 }
                                 else
                                 {
                                    §§push(param1);
                                 }
                                 addr128:
                                 if(§§pop())
                                 {
                                    if(!(_loc5_ && Boolean(param1)))
                                    {
                                       §§push(this.predecessor);
                                    }
                                 }
                                 else
                                 {
                                    §§push(this.successor);
                                 }
                                 _loc3_ = §§pop();
                                 _loc4_ = _loc3_._value;
                                 if(_loc6_)
                                 {
                                    _loc3_.deleteNode();
                                    if(_loc5_)
                                    {
                                    }
                                    §§goto(addr160);
                                 }
                                 this.value = _loc4_;
                                 if(!_loc5_)
                                 {
                                    addr160:
                                    return;
                                 }
                              }
                           }
                           addr101:
                           §§push(§§pop() == §§pop());
                           if(!_loc5_)
                           {
                              §§goto(addr104);
                           }
                           §§goto(addr128);
                        }
                        §§goto(addr101);
                        §§push(1);
                     }
                     §§goto(addr248);
                  }
                  §§push(this._behind);
               }
               §§goto(addr104);
            }
            if(§§pop())
            {
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  this.replaceThisNodeWith(this._behind);
                  if(_loc6_ || _loc2_)
                  {
                     addr182:
                     if(_loc6_ || Boolean(this))
                     {
                        §§push(_loc2_);
                     }
                     return;
                  }
                  §§goto(addr243);
               }
               §§goto(addr243);
            }
            else
            {
               §§goto(addr192);
               §§push(this._front);
            }
            addr209:
            this.value = null;
            if(_loc5_)
            {
            }
            addr251:
            return;
         }
         §§push(this._parent);
         if(!(_loc5_ && Boolean(this)))
         {
            if(§§pop())
            {
               if(!_loc5_)
               {
                  §§goto(addr233);
               }
               §§goto(addr248);
            }
            §§goto(addr243);
         }
         §§goto(addr235);
      }
      
      public function sort(param1:Sprite) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         if(_loc8_ || Boolean(param1))
         {
            if(!this._nodeStack)
            {
               if(!(_loc7_ && _loc2_))
               {
                  this._nodeStack = new Vector.<BinaryTree>();
               }
            }
         }
         var _loc2_:* = this._nodeStack.length = param1.numChildren;
         var _loc3_:* = 0;
         var _loc4_:BinaryTree = this;
         var _loc5_:Boolean = false;
         while(true)
         {
            if(!_loc4_)
            {
               if(_loc8_ || Boolean(_loc2_))
               {
                  break;
               }
            }
            else
            {
               §§push(_loc5_);
               if(!(_loc7_ && Boolean(param1)))
               {
                  if(!§§pop())
                  {
                     if(_loc8_)
                     {
                        §§push(_loc4_._front);
                        if(!_loc7_)
                        {
                           if(§§pop())
                           {
                              addr261:
                              if(!_loc7_)
                              {
                                 this._nodeStack[_loc3_] = _loc4_;
                                 if(_loc7_)
                                 {
                                    §§goto(addr142);
                                 }
                                 _loc3_++;
                                 if(_loc8_)
                                 {
                                    §§push(_loc4_._front);
                                 }
                              }
                              _loc4_ = this._nodeStack[_loc3_];
                              if(!_loc7_)
                              {
                                 this._nodeStack[_loc3_] = null;
                                 if(!(_loc7_ && Boolean(this)))
                                 {
                                    _loc5_ = true;
                                 }
                              }
                              continue;
                           }
                           addr256:
                           if(_loc3_ < 0)
                           {
                              _loc4_ = null;
                              continue;
                           }
                           if(!_loc8_)
                           {
                              break;
                           }
                           §§goto(addr261);
                        }
                        _loc4_ = §§pop();
                        if(_loc8_ || Boolean(this))
                        {
                           _loc5_ = false;
                        }
                        continue;
                     }
                     addr181:
                     §§push(_loc4_.value);
                     if(_loc8_)
                     {
                        §§push(§§pop());
                        if(!_loc7_)
                        {
                           addr189:
                           addr190:
                           if(§§pop())
                           {
                              if(_loc7_ && Boolean(this))
                              {
                              }
                           }
                           addr205:
                           if(§§pop())
                           {
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 addr213:
                                 param1.setChildIndex(_loc4_.value.container,_loc2_);
                                 if(_loc8_)
                                 {
                                 }
                                 addr230:
                                 _loc4_ = _loc4_._behind;
                                 addr228:
                                 if(_loc8_)
                                 {
                                    _loc5_ = false;
                                 }
                                 continue;
                              }
                           }
                           addr221:
                           §§push(_loc4_._behind);
                           if(_loc8_)
                           {
                              if(§§pop())
                              {
                                 if(!_loc7_)
                                 {
                                    §§goto(addr228);
                                 }
                              }
                              else
                              {
                                 §§push(_loc3_);
                                 if(!(_loc7_ && Boolean(_loc3_)))
                                 {
                                    §§push(§§pop() - 1);
                                    if(!(_loc7_ && Boolean(param1)))
                                    {
                                       addr253:
                                       _loc3_ = §§pop();
                                       if(!_loc7_)
                                       {
                                          §§goto(addr256);
                                       }
                                    }
                                 }
                                 §§goto(addr256);
                              }
                           }
                           §§goto(addr230);
                        }
                        §§pop();
                        if(_loc8_)
                        {
                           §§push(_loc4_.value);
                        }
                        §§goto(addr221);
                     }
                     §§goto(addr205);
                     §§push(Boolean(§§pop().container));
                  }
                  §§push(_loc2_);
                  if(!(_loc7_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop() - 1);
                     if(_loc8_ || Boolean(param1))
                     {
                        _loc2_ = §§pop();
                        if(_loc8_)
                        {
                           §§push(_loc2_);
                           if(!(_loc7_ && Boolean(_loc2_)))
                           {
                              §§push(-1);
                              if(_loc8_ || Boolean(this))
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    if(_loc8_ || Boolean(param1))
                                    {
                                       addr142:
                                       return;
                                    }
                                    §§goto(addr205);
                                 }
                                 else
                                 {
                                    §§push(_loc4_);
                                    if(!(_loc7_ && Boolean(this)))
                                    {
                                       §§push(§§pop());
                                       if(_loc8_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc7_ && Boolean(_loc2_))
                                             {
                                             }
                                          }
                                          §§goto(addr189);
                                       }
                                       §§goto(addr190);
                                    }
                                 }
                                 §§goto(addr230);
                              }
                           }
                           §§goto(addr256);
                        }
                        §§goto(addr213);
                     }
                  }
                  §§goto(addr253);
               }
               §§pop();
               if(!_loc7_)
               {
                  §§goto(addr181);
               }
               §§goto(addr213);
            }
            §§goto(addr307);
         }
         this._nodeStack.length = 0;
         addr307:
      }
      
      public function clean() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._behind);
            if(!_loc1_)
            {
               if(§§pop())
               {
                  addr88:
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(this._behind);
                  }
                  this._front = null;
               }
               addr58:
               §§push(this._front);
               if(!_loc1_)
               {
                  if(§§pop())
                  {
                     if(!(_loc1_ && _loc2_))
                     {
                        addr77:
                        §§push(this._front);
                     }
                     §§goto(addr88);
                  }
               }
               if(!§§pop().value)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr88);
                  }
               }
            }
            §§push(§§pop().value);
            if(_loc2_ || _loc1_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     this._behind = null;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr88);
                  }
                  §§goto(addr77);
               }
            }
            §§goto(addr58);
         }
      }
      
      public function handleValueInvalidated(param1:IsoEvent = null) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:ISortable = this._value;
         var _loc3_:BinaryTree = this._root;
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            this.deleteNode();
            if(_loc5_ || Boolean(_loc2_))
            {
            }
            §§goto(addr49);
         }
         this._sortedIsoGroup.queueForSorting(_loc2_);
         addr49:
      }
   }
}

