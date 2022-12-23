select  
  ref_3.ttt as c0, 
  ref_3.ttt as c1, 
  ref_6.student_id4 as c2, 
  ref_3.student_id4 as c3, 
  atan2
-- 1649085740
(
    (select ttt from students3)
      ,
    ref_15.ttt) as c4, 
  coalesce(ref_8.student_id,
    case when subq_0.c3 is NULL then subq_0.c3 else subq_0.c3 end
      ) as c5, 
  ref_6.xxxxxxxx as c6
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_2.xxxxxxxx as c1, 
            ref_0.student_id4 as c2, 
            ref_2.student_id4 as c3
          from 
            students3 as ref_0
              inner join students3 as ref_1
                inner join students3 as ref_2
                on ((1=1))
              on (94 is not NULL)
          where (1=1)) as subq_0
      inner join students3 as ref_3
      on ((((1<>1)) 
            or (subq_0.c1 >
-- 191983739
 ref_3.ttt)) 
          and ((ref_3.ttt is not NULL) 
            or ((1<>1))))
    inner join (select  
              ref_4.student_id2 as c0, 
              ref_4.student_id3 as c1
            from 
              students as ref_4
            where ref_4.student_id3 ^
-- 455388393
 null) as subq_1
        inner join students as ref_5
        on (ref_5.student_id MOD
-- 1916988100
 null)
      inner join students3 as ref_6
          left join students3 as ref_7
              inner join students as ref_8
              on (EXISTS (
                  select  
                      ref_9.ttt as c0, 
                      ref_7.xxxxxxxx as c1, 
                      (select ttt from students3)
                         as c2, 
                      ref_8.student_id3 as c3, 
                      ref_8.student_id3 as c4, 
                      ref_9.student_id4 as c5, 
                      ref_9.student_id4 as c6
                    from 
                      students3 as ref_9
                    where (1=1)))
            right join students as ref_10
              inner join students3 as ref_11
              on (EXISTS (
                  select  
                      ref_12.ttt as c0, 
                      ref_12.ttt as c1
                    from 
                      students3 as ref_12
                    where ref_12.student_id4 AND
-- 139991121
 ref_12.xxxxxxxx))
            on (ref_8.student_id >
-- 1729107776
 ref_8.student_id2)
          on ((select ttt from students3)
                 /
-- 426761527
 ref_6.xxxxxxxx)
        left join students as ref_13
          right join students3 as ref_14
            inner join students3 as ref_15
            on ((ref_14.xxxxxxxx is not NULL) 
                and ((1<>1)))
          on (((1=1)) 
              or ((((1<>1)) 
                  and (ref_14.xxxxxxxx MOD
-- 516889788
 ref_15.xxxxxxxx)) 
                and (((((select ttt from students3)
                           OR
-- 1725888562
 ref_13.student_id3) 
                      or (ref_14.xxxxxxxx &&
-- 2102119446
 ref_15.xxxxxxxx)) 
                    and ((1<>1))) 
                  and (ref_15.student_id4 &
-- 900455021
 ref_14.ttt))))
        on ((1=1))
      on (ref_14.xxxxxxxx XOR
-- 1473577823
 ref_15.ttt)
    on (subq_0.c0 = ref_13.student_id )
where (ref_14.ttt LIKE
-- 592518589
 nullif(case when (ref_13.student_id3 is NULL) 
          or (ref_8.student_id3 &
-- 542347435
 subq_0.c1) then ref_11.xxxxxxxx else ref_11.xxxxxxxx end
        ,
      ref_7.xxxxxxxx)) 
  and ((((1=1)) 
      and ((ref_13.student_id3 is NULL) 
        or (null !=
-- 2007772309
 subq_0.c0))) 
    and (ref_6.ttt /
-- 426761527
 VALUES
-- 696200156
(
        ref_3.ttt)))