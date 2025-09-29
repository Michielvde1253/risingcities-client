package as3isolib.data
{
   import as3isolib.core.as3isolib_internal;
   import as3isolib.events.IsoEvent;
   import eDpLib.events.EventDispatcherProxy;
   
   use namespace as3isolib_internal;
   
   public class Node extends EventDispatcherProxy implements INode
   {
      private static var _IDCount:uint = 0;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         _IDCount = 0;
      }
      
      public const UID:uint;
      
      protected var setID:String;
      
      private var _name:String;
      
      private var _data:Object;
      
      as3isolib_internal var ownerObject:Object;
      
      as3isolib_internal var parentNode:INode;
      
      as3isolib_internal var childrenArray:Array;
      
      public function Node()
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            §§push(this);
            var _loc1_:*;
            §§push(Number((_loc1_ = §§findproperty(_IDCount))._IDCount));
            if(_loc4_)
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  §§push(§§pop() + 1);
               }
               var _loc2_:* = §§pop();
               if(_loc4_ || Boolean(this))
               {
                  _loc1_._IDCount = _loc2_;
               }
            }
            §§pop().UID = §§pop();
            if(!_loc3_)
            {
               this.as3isolib_internal::childrenArray = [];
               if(_loc3_)
               {
               }
               §§goto(addr70);
            }
         }
         super();
         addr70:
      }
      
      public function get id() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.setID);
            if(_loc1_)
            {
               §§push(§§pop() == null);
               if(_loc1_ || _loc1_)
               {
                  if(!§§pop())
                  {
                     if(_loc1_ || Boolean(this))
                     {
                        §§pop();
                        if(_loc1_)
                        {
                        }
                        addr59:
                        §§push("node");
                        if(_loc1_ || Boolean(this))
                        {
                           §§push(§§pop() + this.UID.toString());
                        }
                        §§push(§§pop());
                        if(_loc1_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               addr58:
               if(§§pop())
               {
                  §§goto(addr59);
               }
               else
               {
                  §§push(this.setID);
                  if(_loc1_ || Boolean(this))
                  {
                     addr96:
                     §§push(§§pop());
                  }
               }
            }
            return §§pop();
         }
         §§push(this.setID);
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr58);
            §§push(§§pop() == "");
         }
         §§goto(addr96);
      }
      
      public function set id(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.setID = param1;
         }
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._name = param1;
         }
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._data = param1;
         }
      }
      
      public function get owner() : Object
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§goto(addr26);
         }
         addr26:
         if(!this.as3isolib_internal::ownerObject)
         {
            §§push(this.as3isolib_internal::parentNode);
         }
         this.as3isolib_internal::ownerObject;
         return §§pop();
      }
      
      public function get hasParent() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§goto(addr28);
         }
         §§push(true);
         if(_loc1_ || _loc2_)
         {
         }
         addr28:
         if(!this.as3isolib_internal::parentNode)
         {
            §§push(false);
         }
         return §§pop();
      }
      
      public function get parent() : INode
      {
         return this.as3isolib_internal::parentNode;
      }
      
      public function getRootNode() : INode
      {
         var _loc1_:INode = this;
         while(_loc1_.hasParent)
         {
            _loc1_ = _loc1_.parent;
         }
         return _loc1_;
      }
      
      public function getDescendantNodes(param1:Boolean = false) : Array
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:INode = null;
         var _loc2_:Array = [];
         for each(_loc3_ in this.as3isolib_internal::childrenArray)
         {
            if(!(_loc7_ || Boolean(_loc2_)))
            {
               continue;
            }
            if(_loc3_.children.length <= 0)
            {
               _loc2_.push(_loc3_);
               continue;
            }
            if(_loc6_ && Boolean(_loc3_))
            {
               continue;
            }
            _loc2_ = _loc2_.concat(_loc3_.getDescendantNodes(param1));
            if(_loc7_ || Boolean(_loc2_))
            {
               if(param1)
               {
                  if(_loc6_ && param1)
                  {
                  }
               }
               addr92:
               continue;
            }
            _loc2_.push(_loc3_);
            §§goto(addr92);
         }
         return _loc2_;
      }
      
      public function contains(param1:INode) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:INode = null;
         if(_loc5_)
         {
            §§push(param1.hasParent);
            if(_loc5_ || _loc3_)
            {
               if(§§pop())
               {
                  if(_loc6_)
                  {
                  }
               }
               var _loc3_:int = 0;
               var _loc4_:* = this.as3isolib_internal::childrenArray;
               while(true)
               {
                  for each(_loc2_ in _loc4_)
                  {
                     if(!_loc5_)
                     {
                        break;
                     }
                     if(_loc2_ == param1)
                     {
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           break;
                        }
                     }
                  }
                  return false;
               }
               return true;
            }
            §§goto(addr41);
         }
         addr41:
         param1.parent == this;
         return §§pop();
      }
      
      public function get children() : Array
      {
         return this.as3isolib_internal::childrenArray;
      }
      
      public function get numChildren() : uint
      {
         return this.as3isolib_internal::childrenArray.length;
      }
      
      public function addChild(param1:INode) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.addChildAt(param1,this.numChildren);
         }
      }
      
      public function addChildAt(param1:INode, param2:uint) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:INode = null;
         if(_loc6_ || Boolean(param1))
         {
            if(this.getChildByID(param1.id))
            {
               if(_loc6_)
               {
                  return;
               }
            }
            else
            {
               if(param1.hasParent)
               {
                  if(_loc6_)
                  {
                  }
                  addr71:
                  this.as3isolib_internal::childrenArray.splice(param2,0,param1);
               }
               addr59:
               Node(param1).as3isolib_internal::parentNode = this;
               if(!(_loc5_ && Boolean(this)))
               {
                  §§goto(addr71);
               }
            }
            var _loc3_:IsoEvent = new IsoEvent(IsoEvent.CHILD_ADDED);
            if(_loc6_ || Boolean(param1))
            {
               _loc3_.newValue = param1;
               if(_loc6_ || Boolean(param1))
               {
               }
               §§goto(addr110);
            }
            dispatchEvent(_loc3_);
            addr110:
            return;
         }
         _loc4_ = param1.parent;
         _loc4_.removeChildByID(param1.id);
         §§goto(addr59);
      }
      
      public function getChildAt(param1:uint) : INode
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1 >= this.numChildren)
            {
               if(_loc2_)
               {
               }
            }
            return INode(this.as3isolib_internal::childrenArray[param1]);
         }
         throw new Error("");
      }
      
      public function getChildIndex(param1:INode) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:int = 0;
         while(true)
         {
            §§push(_loc2_);
            if(_loc4_)
            {
               if(§§pop() < this.numChildren)
               {
                  if(param1 == this.as3isolib_internal::childrenArray[_loc2_])
                  {
                     if(_loc4_)
                     {
                        §§push(_loc2_);
                        if(!_loc3_)
                        {
                           return §§pop();
                        }
                        break;
                     }
                  }
                  _loc2_++;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     continue;
                  }
               }
               §§push(-1);
            }
            break;
         }
         return §§pop();
      }
      
      public function setChildIndex(param1:INode, param2:uint) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc4_:INode = null;
         var _loc5_:Boolean = false;
         §§push(this.getChildIndex(param1));
         if(!_loc9_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(_loc8_)
         {
            §§push(_loc3_);
            if(_loc8_)
            {
               §§goto(addr54);
            }
            addr40:
            if(§§pop() <= -1)
            {
               throw new Error("");
            }
            if(!_loc9_)
            {
               this.as3isolib_internal::childrenArray.splice(_loc3_,1);
               if(!_loc9_)
               {
                  §§goto(addr51);
               }
            }
            §§goto(addr51);
         }
         §§push(_loc3_);
         if(!_loc9_)
         {
            §§goto(addr40);
         }
         addr54:
         if(§§pop() == param2)
         {
            if(!_loc9_)
            {
               return;
            }
            addr51:
            _loc5_ = false;
            §§push(0);
         }
         for each(_loc4_ in this.as3isolib_internal::childrenArray)
         {
            if(_loc4_ == param1)
            {
               if(!(_loc9_ && Boolean(param2)))
               {
                  _loc5_ = true;
               }
            }
         }
         if(!(_loc9_ && Boolean(param1)))
         {
            if(_loc5_)
            {
               if(!_loc9_)
               {
                  throw new Error("");
               }
               addr161:
               addr147:
            }
            else
            {
               if(param2 >= this.numChildren)
               {
                  if(_loc9_ && Boolean(this))
                  {
                  }
                  §§goto(addr161);
               }
               else
               {
                  §§push(this.as3isolib_internal::childrenArray);
               }
               addr150:
               §§pop().splice(param2,0,param1);
               if(!(_loc9_ && _loc3_))
               {
                  §§goto(addr161);
               }
            }
            §§goto(addr166);
         }
         §§push(this.as3isolib_internal::childrenArray);
         if(_loc8_ || Boolean(param2))
         {
            §§pop().push(param1);
            if(!(_loc9_ && Boolean(this)))
            {
               §§goto(addr147);
            }
         }
         else
         {
            §§goto(addr150);
         }
         addr166:
      }
      
      public function removeChild(param1:INode) : INode
      {
         return this.removeChildByID(param1.id);
      }
      
      public function removeChildAt(param1:uint) : INode
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:INode = null;
         if(!_loc4_)
         {
            if(param1 >= this.numChildren)
            {
               if(!_loc4_)
               {
                  return null;
               }
            }
         }
         _loc2_ = INode(this.as3isolib_internal::childrenArray[param1]);
         return this.removeChildByID(_loc2_.id);
      }
      
      public function removeChildByID(param1:String) : INode
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:* = 0;
         var _loc4_:IsoEvent = null;
         var _loc2_:INode = this.getChildByID(param1);
         if(_loc6_)
         {
            if(_loc2_)
            {
               if(_loc6_)
               {
                  Node(_loc2_).as3isolib_internal::parentNode = null;
               }
            }
            §§goto(addr107);
         }
         loop0:
         while(true)
         {
            §§push(_loc3_);
            while(§§pop() < this.as3isolib_internal::childrenArray.length)
            {
               if(_loc2_ == this.as3isolib_internal::childrenArray[_loc3_])
               {
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     this.as3isolib_internal::childrenArray.splice(_loc3_,1);
                     if(_loc5_)
                     {
                     }
                     break;
                  }
                  continue loop0;
               }
               §§push(_loc3_);
               if(_loc6_)
               {
                  §§push(uint(§§pop() + 1));
                  if(!_loc5_)
                  {
                     _loc3_ = §§pop();
                     if(_loc5_)
                     {
                        break;
                     }
                     continue loop0;
                  }
               }
            }
            _loc4_ = new IsoEvent(IsoEvent.CHILD_REMOVED);
            _loc4_.newValue = _loc2_;
            if(_loc6_ || Boolean(this))
            {
               dispatchEvent(_loc4_);
            }
            addr107:
            return _loc2_;
         }
      }
      
      public function removeAllChildren() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:INode = null;
         for each(_loc1_ in this.as3isolib_internal::childrenArray)
         {
            if(_loc4_ || Boolean(_loc1_))
            {
               Node(_loc1_).as3isolib_internal::parentNode = null;
            }
         }
         if(!_loc5_)
         {
            this.as3isolib_internal::childrenArray.length = 0;
         }
      }
      
      public function getChildByID(param1:String) : INode
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:* = null;
         var _loc3_:INode = null;
         for each(_loc3_ in this.as3isolib_internal::childrenArray)
         {
            if(_loc6_ || Boolean(_loc2_))
            {
               §§push(_loc3_.id);
               if(!_loc7_)
               {
                  §§push(§§pop());
                  if(_loc6_)
                  {
                     _loc2_ = §§pop();
                     if(!(_loc6_ || Boolean(param1)))
                     {
                        continue;
                     }
                     §§push(_loc2_);
                  }
               }
               if(§§pop() == param1)
               {
                  if(_loc6_)
                  {
                     return _loc3_;
                  }
               }
            }
         }
         return null;
      }
   }
}

