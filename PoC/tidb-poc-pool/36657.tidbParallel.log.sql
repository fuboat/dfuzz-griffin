select  
  ref_6.student_id as c0, 
  ref_5.student_id as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  nullif(ref_0.student_id2,
    (select student_id from students)
      ) as c4, 
  case when case when ((select ttt from students3)
               LIKE
-- 204393169
 ref_6.student_id3) 
          or (ref_0.student_id is NULL) then case when subq_0.c1 %
-- 1675498940
 subq_0.c0 then ELT
-- 796664164
(
            ref_0.student_id3,
            null) else ELT
-- 796664164
(
            ref_0.student_id3,
            null) end
           else case when subq_0.c1 %
-- 1675498940
 subq_0.c0 then ELT
-- 796664164
(
            ref_0.student_id3,
            null) else ELT
-- 796664164
(
            ref_0.student_id3,
            null) end
           end
         &&
-- 613418791
 coalesce(null,
        case when (((1=1)) 
              or (null !=
-- 334870019
 subq_0.c0)) 
            or (ref_5.student_id2 &
-- 263810615
 (select ttt from students3)
                ) then case when ref_0.student_id3 >=
-- 605419535
 (select ttt from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when ref_0.student_id3 >=
-- 605419535
 (select ttt from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
          ) then ref_5.student_id else ref_5.student_id end
     as c5, 
  ref_5.student_id2 as c6
from 
  students as ref_0
    right join (select  
            ref_3.xxxxxxxx as c0, 
            (select student_id3 from students)
               as c1
          from 
            students3 as ref_1
              inner join students3 as ref_2
                inner join students3 as ref_3
                  inner join students as ref_4
                  on ((select student_id from students)
                         OR
-- 1741462701
 ref_4.student_id)
                on ((ref_2.ttt OR
-- 1146162141
 ref_3.ttt) 
                    or (ref_3.student_id4 is NULL))
              on (ref_1.ttt = ref_3.ttt )
          where ((null LIKE
-- 356359602
 ref_3.student_id4) 
              and (null AND
-- 1661625565
 ref_2.xxxxxxxx)) 
            or (ref_2.ttt |
-- 1043376243
 ref_1.student_id4)) as subq_0
      right join students as ref_5
        inner join students as ref_6
        on (null >=
-- 2114168275
 null)
      on (subq_0.c1 = ref_6.student_id )
    on (SUBDATE
-- 1694016001
(
          null,
          ref_6.student_id2) !=
-- 1338136476
 subq_0.c0)
where ref_0.student_id3 <
-- 1053713271
 JSON_UNQUOTE
-- 1264249758
(
    case when subq_0.c1 *
-- 2005525173
 ref_0.student_id3 then subq_0.c0 else subq_0.c0 end
      )