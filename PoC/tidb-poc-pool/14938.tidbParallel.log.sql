WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    48 as c1, 
    case when subq_0.c2 >=
-- 282828202
 subq_0.c1 then (select ttt from students3)
         else (select ttt from students3)
         end
       as c2
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2
        from 
          students3 as ref_0
        where ref_0.ttt /
-- 841148365
 ref_0.ttt) as subq_0
  where subq_0.c0 &
-- 1984210012
 subq_0.c2), 

jennifer_1 AS (select  
    (select student_id2 from students)
       as c0, 
    ref_5.student_id2 as c1, 
    ref_8.student_id2 as c2
  from 
    students as ref_1
          left join students3 as ref_2
          on (ref_1.student_id3 = ref_2.student_id4 )
        inner join students as ref_3
          right join students3 as ref_4
          on (ref_3.student_id3 = ref_4.student_id4 )
        on ((1<>1))
      right join students as ref_5
          inner join students3 as ref_6
          on (ref_6.xxxxxxxx |
-- 991810563
 ref_6.xxxxxxxx)
        right join students3 as ref_7
          inner join students as ref_8
              inner join students3 as ref_9
              on (ref_9.xxxxxxxx !=
-- 2145174067
 (select student_id from students)
                    )
            left join students3 as ref_10
                inner join students as ref_11
                on (ref_10.student_id4 XOR
-- 1826620483
 ref_11.student_id)
              right join students as ref_12
              on (ref_12.student_id3 MOD
-- 1186631626
 ref_10.xxxxxxxx)
            on (ref_11.student_id3 >=
-- 1266235189
 ref_10.ttt)
          on (ref_7.ttt <>
-- 1642548899
 ref_12.student_id3)
        on (ref_7.ttt <=
-- 745425661
 ref_7.student_id4)
      on (ref_3.student_id2 !=
-- 783368690
 ref_2.ttt)
  where coalesce(case when ref_9.xxxxxxxx is not NULL then ref_2.student_id4 else ref_2.student_id4 end
        ,
      5) /
-- 1987231011
 ref_2.xxxxxxxx)
select  
    subq_1.c6 as c0, 
    subq_1.c0 as c1, 
    subq_1.c8 as c2, 
    (select student_id2 from students)
       as c3
  from 
    (select  
          ref_16.c2 as c0, 
          ref_13.c1 as c1, 
          ref_16.c2 as c2, 
          ref_18.c0 as c3, 
          ref_16.c1 as c4, 
          ref_14.student_id2 as c5, 
          ref_14.student_id as c6, 
          ref_17.student_id2 as c7, 
          ref_15.c0 as c8, 
          ref_18.c1 as c9
        from 
          jennifer_0 as ref_13
              left join students as ref_14
              on (ref_13.c1 = ref_14.student_id )
            inner join jennifer_1 as ref_15
                inner join jennifer_0 as ref_16
                on (ref_15.c1 <=
-- 1143408282
 ref_15.c0)
              left join students as ref_17
                right join jennifer_0 as ref_18
                on (ref_18.c1 is NULL)
              on (((1<>1)) 
                  or (ref_18.c0 ^
-- 1204275569
 ref_17.student_id2))
            on (ref_16.c0 >
-- 337739299
 ref_18.c0)
        where ref_17.student_id2 *
-- 1117142618
 ref_13.c2) as subq_1
  where VALUES
-- 782630773
(
      subq_1.c9) !=
-- 1315634022
 null
