package net.bigpoint.as3toolbox.pathwalkmanager.walker.objects
{
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import net.bigpoint.as3toolbox.pathwalkmanager.PathWalkManager;
   import net.bigpoint.as3toolbox.pathwalkmanager.events.PathEvent;
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalker;
   
   public class FriendlyWalker extends SimpleWalker
   {
      private var _friends:Vector.<Class>;
      
      private var _friendsMet:Vector.<IWalker>;
      
      public function FriendlyWalker(param1:String, param2:String)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            super(param1,param2);
            if(_loc4_ || _loc3_)
            {
               this._friends = new Vector.<Class>();
               if(_loc3_ && Boolean(param2))
               {
               }
               §§goto(addr65);
            }
         }
         this._friendsMet = new Vector.<IWalker>();
         addr65:
      }
      
      public function get friends() : Vector.<Class>
      {
         return this._friends;
      }
      
      public function get friendsMetList() : Vector.<IWalker>
      {
         return this._friendsMet;
      }
      
      override public function cellChanged() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         do
         {
            if(!this._friendsMet.length)
            {
               if(_loc1_ || Boolean(this))
               {
                  super.cellChanged();
               }
               break;
            }
            this._friendsMet.pop();
         }
         while(_loc1_ || Boolean(this));
         
      }
      
      override public function cellUpdate() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:IWalker = null;
         if(!(_loc5_ && Boolean(_loc1_)))
         {
            if(!this.friends.length)
            {
               if(_loc4_ || _loc3_)
               {
                  return;
               }
            }
         }
         var _loc2_:int = 0;
         var _loc3_:* = PathWalkManager.instance.walkerContainer.walkers;
         for each(_loc1_ in _loc3_)
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(_loc1_.currentCell);
               if(_loc4_ || Boolean(_loc2_))
               {
                  addr115:
                  §§push(§§pop().x);
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§push(§§pop() == this.currentCell.x);
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(!§§pop());
                        if(_loc4_ || Boolean(this))
                        {
                           if(!§§pop())
                           {
                              if(_loc4_)
                              {
                                 §§pop();
                                 if(!(_loc4_ || Boolean(this)))
                                 {
                                    continue;
                                 }
                                 §§push(_loc1_.currentCell);
                              }
                           }
                        }
                        addr127:
                        if(§§pop())
                        {
                           if(_loc4_ || Boolean(_loc1_))
                           {
                              continue;
                           }
                           addr180:
                           this._friendsMet.push(_loc1_);
                           if(!_loc4_)
                           {
                              continue;
                           }
                        }
                        else if(this.friends.indexOf(getDefinitionByName(getQualifiedClassName(_loc1_))) == -1)
                        {
                           if(_loc4_ || _loc3_)
                           {
                              continue;
                           }
                           §§goto(addr180);
                        }
                        else if(_loc1_ === this)
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr180);
                           }
                        }
                        else
                        {
                           if(this._friendsMet.indexOf(_loc1_) != -1)
                           {
                              continue;
                           }
                           if(_loc4_ || Boolean(this))
                           {
                              §§goto(addr180);
                           }
                        }
                        this.friendMet();
                        continue;
                     }
                     addr126:
                     §§goto(addr127);
                     §§push(!§§pop());
                  }
                  §§push(§§pop() == this.currentCell.y);
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr126);
                  }
                  §§goto(addr127);
               }
               §§goto(addr115);
               §§push(§§pop().y);
            }
         }
      }
      
      public function friendMet() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            dispatchEvent(new PathEvent(PathEvent.FRIEND_FOUND));
         }
      }
   }
}

