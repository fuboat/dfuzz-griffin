select  
  ref_4.student_id3 as c0, 
  ref_5.student_id2 as c1, 
  ref_13.student_id3 as c2, 
  case when EXISTS (
      select  
          subq_0.c1 as c0, 
          ref_10.student_id as c1, 
          (select student_id4 from students3)
             as c2
        from 
          students as ref_15
        where ref_4.student_id is not NULL) then ref_8.student_id2 else ref_8.student_id2 end
     as c3, 
  ref_3.student_id as c4, 
  ref_11.student_id4 as c5, 
  ref_13.student_id3 as c6
from 
  students as ref_0
          left join students as ref_1
            right join students3 as ref_2
              inner join students as ref_3
                left join students as ref_4
                on ((null <>
-- 1950627365
 ref_3.student_id) 
                    or ((select ttt from students3)
                         <=
-- 557465977
 ref_4.student_id))
              on (ref_2.ttt &
-- 575617312
 ref_4.student_id)
            on (((1=1)) 
                and (((1<>1)) 
                  or (ref_2.xxxxxxxx <=
-- 392816597
 ref_1.student_id3)))
          on ((ref_0.student_id is not NULL) 
              and (ref_2.xxxxxxxx LIKE
-- 662156191
 ref_2.xxxxxxxx))
        inner join students as ref_5
        on (ref_2.ttt MOD
-- 344695980
 ref_2.xxxxxxxx)
      right join (select  
              ref_7.student_id as c0, 
              ref_7.student_id2 as c1, 
              ref_6.student_id as c2, 
              ref_7.student_id3 as c3, 
              ref_7.student_id3 as c4, 
              ref_6.student_id as c5, 
              ref_7.student_id as c6, 
              ref_6.student_id2 as c7, 
              ref_6.student_id as c8, 
              ref_7.student_id as c9
            from 
              students as ref_6
                inner join students as ref_7
                on (ref_6.student_id = ref_7.student_id )
            where ref_6.student_id3 MOD
-- 992896776
 (select ttt from students3)
                ) as subq_0
        inner join students as ref_8
            right join students as ref_9
              left join students as ref_10
                inner join students3 as ref_11
                on (ref_10.student_id !=
-- 2035968825
 ref_11.xxxxxxxx)
              on (ref_9.student_id2 = ref_10.student_id )
            on (ref_8.student_id2 = ref_10.student_id )
          right join students as ref_12
          on (ref_11.xxxxxxxx is not NULL)
        on (ref_11.xxxxxxxx OR
-- 1051406228
 ref_12.student_id2)
      on (ref_11.xxxxxxxx =
-- 1333115096
 ref_2.xxxxxxxx)
    inner join students as ref_13
      left join students as ref_14
      on (ref_13.student_id3 = ref_14.student_id )
    on (ref_10.student_id3 = ref_14.student_id )
where (select student_id from students)
     /
-- 1079945681
 coalesce(ref_2.xxxxxxxx,
    VALUES
-- 1019583234
(
      ref_11.xxxxxxxx))