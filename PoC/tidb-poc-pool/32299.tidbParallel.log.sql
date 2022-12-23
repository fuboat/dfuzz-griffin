select  
  (select student_id3 from students)
     as c0, 
  subq_0.c0 as c1, 
  ISNULL
-- 848904405
(
    null) as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  json_object
-- 223888966
(
    (select ttt from students3)
      ,
    nullif(case when subq_0.c1 is not NULL then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      null)) as c5
from 
  (select  
        (select student_id3 from students)
           as c0, 
        ref_4.student_id2 as c1
      from 
        students as ref_0
              inner join students as ref_1
                inner join students as ref_2
                on (((select ttt from students3)
                         %
-- 1639672320
 null) 
                    and (null ||
-- 1346293807
 ref_1.student_id))
              on ((EXISTS (
                    select  
                        ref_3.xxxxxxxx as c0, 
                        ref_1.student_id3 as c1
                      from 
                        students3 as ref_3
                      where ref_3.xxxxxxxx *
-- 1108400044
 ref_3.ttt)) 
                  or ((select ttt from students3)
                       AND
-- 156046341
 ref_1.student_id3))
            inner join students as ref_4
              right join students as ref_5
              on (ref_4.student_id2 = ref_5.student_id )
            on (null !=
-- 1723810686
 (select ttt from students3)
                  )
          right join students3 as ref_6
            inner join students3 as ref_7
            on (ref_6.ttt ^
-- 2142068427
 ref_6.student_id4)
          on (ref_7.ttt *
-- 468358023
 ref_0.student_id3)
      where ref_7.ttt <>
-- 1443911745
 ref_7.ttt) as subq_0
where VALUES
-- 323791664
(
    subq_0.c1) !=
-- 299872531
 case when case when (subq_0.c1 |
-- 1561397607
 null) 
          or ((select xxxxxxxx from students3)
               !=
-- 299872531
 (select ttt from students3)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         >=
-- 1870912643
 case when (select xxxxxxxx from students3)
             %
-- 263810615
 (select xxxxxxxx from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         then coalesce((select ttt from students3)
        ,
      case when (1<>1) then case when (null LIKE
-- 719824015
 (select ttt from students3)
                ) 
            or (null !=
-- 1831265917
 (select xxxxxxxx from students3)
                ) then null else null end
           else case when (null LIKE
-- 719824015
 (select ttt from students3)
                ) 
            or (null !=
-- 1831265917
 (select xxxxxxxx from students3)
                ) then null else null end
           end
        ) else coalesce((select ttt from students3)
        ,
      case when (1<>1) then case when (null LIKE
-- 719824015
 (select ttt from students3)
                ) 
            or (null !=
-- 1831265917
 (select xxxxxxxx from students3)
                ) then null else null end
           else case when (null LIKE
-- 719824015
 (select ttt from students3)
                ) 
            or (null !=
-- 1831265917
 (select xxxxxxxx from students3)
                ) then null else null end
           end
        ) end
    