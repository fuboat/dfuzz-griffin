WITH 
jennifer_0 AS (select  
    ref_0.xxxxxxxx as c0
  from 
    students3 as ref_0
      right join (select  
            (select ttt from students3)
               as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_1.xxxxxxxx as c2, 
            ref_1.ttt as c3
          from 
            students3 as ref_1
              left join students3 as ref_2
              on ((1=1))
          where ((1<>1)) 
            or (ref_1.ttt is NULL)) as subq_0
      on ((ref_0.student_id4 =
-- 1555319301
 subq_0.c0) 
          or ((ref_0.student_id4 <
-- 1544617505
 ref_0.xxxxxxxx) 
            or ((ref_0.xxxxxxxx is NULL) 
              and ((select student_id from students)
                   XOR
-- 1745790417
 subq_0.c0))))
  where ref_0.student_id4 !=
-- 1350490027
 case when (1<>1) then subq_0.c0 else subq_0.c0 end
      ), 

jennifer_1 AS (select  
    ref_7.ttt as c0, 
    ref_5.student_id3 as c1, 
    ref_4.xxxxxxxx as c2, 
    (select student_id from students)
       as c3, 
    ref_9.student_id2 as c4, 
    subq_1.c5 as c5, 
    ref_7.xxxxxxxx as c6, 
    ref_11.ttt as c7
  from 
    students as ref_3
          right join students3 as ref_4
              right join students as ref_5
              on (ref_4.ttt *
-- 1703964683
 ref_4.ttt)
            left join students as ref_6
                inner join students3 as ref_7
                on (ref_6.student_id &
-- 760313750
 ref_7.ttt)
              inner join students3 as ref_8
              on ((ref_8.student_id4 %
-- 608413784
 ref_8.ttt) 
                  and (((1=1)) 
                    or (ref_7.ttt <
-- 1395235128
 (select student_id4 from students3)
                        )))
            on (((1=1)) 
                or (ref_8.ttt is NULL))
          on (ref_3.student_id2 LIKE
-- 1473144500
 ref_7.ttt)
        inner join students as ref_9
          inner join students3 as ref_10
                inner join students3 as ref_11
                on (ref_11.student_id4 =
-- 697517721
 ref_11.xxxxxxxx)
              inner join students as ref_12
              on (ref_11.xxxxxxxx MOD
-- 2002495425
 ref_12.student_id3)
            left join students3 as ref_13
            on ((ref_12.student_id2 is NULL) 
                or ((4 *
-- 1409959708
 ref_13.ttt) 
                  and ((1=1))))
          on ((1<>1))
        on (ref_11.xxxxxxxx |
-- 1605539862
 ref_10.ttt)
      right join (select  
            ref_14.student_id2 as c0, 
            ref_14.student_id3 as c1, 
            ref_15.xxxxxxxx as c2, 
            ref_14.student_id as c3, 
            58 as c4, 
            ref_15.student_id4 as c5, 
            ref_14.student_id as c6, 
            ref_14.student_id3 as c7
          from 
            students as ref_14
              inner join students3 as ref_15
              on ((1<>1))
          where (1<>1)) as subq_1
      on (ref_11.student_id4 = subq_1.c0 )
  where (VALUES
-- 1118520168
(
        ref_8.ttt) &
-- 939819582
 ref_6.student_id) 
    or (ref_5.student_id MOD
-- 1402961682
 ref_11.ttt)), 

jennifer_2 AS (select  
    ref_16.student_id2 as c0, 
    case when ((1<>1)) 
        and (ref_16.student_id MOD
-- 337453826
 ref_16.student_id3) then ref_16.student_id else ref_16.student_id end
       as c1
  from 
    students as ref_16
  where nullif(null,
      nullif((select ttt from students3)
          ,
        (select ttt from students3)
          )) /
-- 155324914
 case when ref_16.student_id3 is not NULL then (select ttt from students3)
         else (select ttt from students3)
         end
      )
select  
    ref_19.c0 as c0, 
    ref_21.student_id2 as c1, 
    ref_19.c0 as c2, 
    ref_21.student_id2 as c3, 
    ref_20.student_id3 as c4, 
    ref_20.student_id3 as c5, 
    ref_18.c3 as c6, 
    ref_21.student_id as c7, 
    ref_19.c0 as c8, 
    ref_20.student_id2 as c9
  from 
    jennifer_0 as ref_17
        inner join jennifer_1 as ref_18
            inner join jennifer_0 as ref_19
            on ((ref_18.c6 &
-- 1469348094
 null) 
                or (ref_19.c0 is NULL))
          left join students as ref_20
          on ((1<>1))
        on (ref_17.c0 = ref_19.c0 )
      inner join students as ref_21
      on (ref_18.c1 = ref_21.student_id )
  where (ref_18.c0 MOD
-- 2416949
 ref_18.c7) 
    or (EXISTS (
      select  
          ref_19.c0 as c0, 
          ref_21.student_id as c1, 
          47 as c2, 
          ref_21.student_id3 as c3, 
          ref_19.c0 as c4
        from 
          students as ref_22
            inner join students3 as ref_23
            on (((1=1)) 
                or (((ref_18.c6 !=
-- 294702567
 ref_23.ttt) 
                    and (ref_23.student_id4 is NULL)) 
                  and (ref_18.c6 |
-- 1605539862
 ref_23.ttt)))
        where ref_20.student_id3 is NULL))
